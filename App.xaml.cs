using System;
using System.Windows;
using ArtemisEditor.Services;

namespace ArtemisEditor
{
    /// <summary>
    /// Interaction logic for App.xaml
    /// </summary>
    public partial class App : Application
    {
        // Services that should be available throughout the application
        public static SettingsService SettingsService { get; private set; }
        public static FileService FileService { get; private set; }
        public static ScriptExecutor ScriptExecutor { get; private set; }

        protected override void OnStartup(StartupEventArgs e)
        {
            base.OnStartup(e);

            // Initialize services
            SettingsService = new SettingsService();
            FileService = new FileService();
            ScriptExecutor = new ScriptExecutor();

            // Load user settings
            SettingsService.LoadSettings();

            // Register global exception handlers
            AppDomain.CurrentDomain.UnhandledException += (sender, args) =>
            {
                HandleException((Exception)args.ExceptionObject, "Application Domain Unhandled Exception");
            };

            DispatcherUnhandledException += (sender, args) =>
            {
                HandleException(args.Exception, "Dispatcher Unhandled Exception");
                args.Handled = true;
            };
        }

        protected override void OnExit(ExitEventArgs e)
        {
            // Save settings on exit
            SettingsService.SaveSettings();

            base.OnExit(e);
        }

        private void HandleException(Exception ex, string source)
        {
            // Log exception
            Console.WriteLine($"{source}: {ex.Message}");
            Console.WriteLine(ex.StackTrace);

            // Show error to user
            MessageBox.Show(
                $"An error occurred: {ex.Message}\n\nPlease contact support if this issue persists.",
                "Error",
                MessageBoxButton.OK,
                MessageBoxImage.Error
            );
        }
    }
}