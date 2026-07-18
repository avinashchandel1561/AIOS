import { Box, Typography, Grid, Paper } from "@mui/material";

const DashboardPage = () => {
  return (
    <Box>
      <Typography variant="h4" gutterBottom fontWeight={700}>
        Dashboard
      </Typography>
      <Typography variant="body1" color="text.secondary" sx={{ mb: 4 }}>
        Welcome to AIOS — your AI-powered personal assistant.
      </Typography>
      <Grid container spacing={3}>
        {[
          "Documents",
          "Tasks",
          "Fitness",
          "Coding",
          "Learning",
          "Planner",
          "Research",
          "Memory",
        ].map((module) => (
          <Grid item xs={12} sm={6} md={3} key={module}>
            <Paper
              sx={{
                p: 3,
                textAlign: "center",
                cursor: "pointer",
                transition: "transform 0.2s",
                "&:hover": { transform: "translateY(-4px)" },
              }}
              elevation={2}
            >
              <Typography variant="h6">{module}</Typography>
            </Paper>
          </Grid>
        ))}
      </Grid>
    </Box>
  );
};

export default DashboardPage;
