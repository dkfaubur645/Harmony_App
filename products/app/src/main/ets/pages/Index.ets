import { QuickStartPage } from 'quickstart';
import { CourseLearning } from 'learning';

@Entry
@Component
struct Index {
  build() {
    Column() {
      // QuickStartPage()
      CourseLearning()
    }
  }
}