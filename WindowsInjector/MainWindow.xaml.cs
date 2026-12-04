using System.IO;
using System.Windows;
using Microsoft.Win32;

namespace VioletInjector;

public partial class MainWindow : Window
{
    private string? _selectedFile;

    public MainWindow()
    {
        InitializeComponent();
    }

    private void BrowsePayload_Click(object sender, RoutedEventArgs e)
    {
        var dialog = new OpenFileDialog
        {
            Title = "Select a release file to inspect",
            Filter = "All files (*.*)|*.*",
            CheckFileExists = true
        };

        if (dialog.ShowDialog() != true) return;
        _selectedFile = dialog.FileName;
        PayloadPath.Text = Path.GetFileName(_selectedFile);
        PayloadStatus.Text = "Selected locally. Nothing has been executed.";
    }

    private void Inspect_Click(object sender, RoutedEventArgs e)
    {
        if (string.IsNullOrWhiteSpace(_selectedFile) || !File.Exists(_selectedFile))
        {
            PayloadStatus.Text = "Choose an existing file first.";
            return;
        }

        var info = new FileInfo(_selectedFile);
        PayloadStatus.Text = $"File: {info.Name} • Size: {info.Length:N0} bytes • Inspection only; not executed.";
        MessageBox.Show(
            "This preview only reads basic file metadata. It does not load or execute the selected file. The release must be independently reviewed before any integration.",
            "Violet — inspection only",
            MessageBoxButton.OK,
            MessageBoxImage.Information);
    }
}
