<template>
  <div>
    <el-row>
      <el-col :span="4" v-for="(image, index) in imageList" :key="index">
        <el-image :src="image.src" :preview-src-list="imageList.map(img => img.src)" @click="handleImageClick(index)">
        </el-image>
      </el-col>
    </el-row>

    <!-- 图片放大展示遮罩层 -->
    <div class="image-mask" v-if="isImageVisible" @click="handleMaskClick">
      <div class="image-container">
        <el-carousel :interval="0" arrow="always" @change="handleCarouselChange">
          <el-carousel-item v-for="(image, index) in imageList" :key="index">
            <img :src="image.src" alt="image" class="large-image">
          </el-carousel-item>
        </el-carousel>
      </div>
    </div>
  </div>
</template>

<script>
export default {
   props: {
      imageList: {
        type: Array,
        default: () => []
      }
    },
  data() {
    return {
      images: [
        { src: 'https://picsum.photos/200/300?random=1' },
        { src: 'https://picsum.photos/200/300?random=2' },
        { src: 'https://picsum.photos/200/300?random=3' },
        { src: 'https://picsum.photos/200/300?random=4' }
      ],
      isImageVisible: false,
      currentIndex: 0
    };
  },
  methods: {
    handleImageClick(index) {
      this.currentIndex = index;
      this.isImageVisible = true;
    },
    handleMaskClick() {
      this.isImageVisible = false;
    },
    handleCarouselChange(index) {
      this.currentIndex = index;
    }
  }
};
</script>

<style scoped>
.image-mask {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background-color: rgba(0, 0, 0, 0.7);
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 1000;
}

.image-container {
  position: relative;
  background-color: white;
  border-radius: 5px;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
}

.close-button {
  position: absolute;
  top: 10px;
  right: 10px;
}

.large-image {
  width: 800px;
  height: auto;
  max-width: 90vw;
  max-height: 90vh;
}
</style>
