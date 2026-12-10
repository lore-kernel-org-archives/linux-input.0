Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916567;
	b=AKAj7XLBPZHfwuOFIfEkm/6y7faMOVMyNLYT+JY683Rlo1qYNUAc/ny+A/0dV9MeYxln
	 0GMGKIJEYjP9DbMoj7q6idox11mUPFjR5QZgkbkzvCMCXAHkgfFf2uapsYc+1FQ5hvxWR
	 KqYc4ISRLK593St+u8n1Y4tqwiLuhJZXuOixil9zP+ZoTT55rfOBiNamE+eMZs+HCvel2
	 OcJpZDX70nldd7udQDkW9v6Kv9NzuvBlOgaPW3A+LyH9yje2fEnIpMZW5ksOqqYf7LfKX
	 QHy1d6PEHBl5/UDsSSy4292+ikCiJwd0iQzwUPIPmE02A07y4IM00lt1PEbTSU607Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916567;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=g/leD15bgGtbQNTMuoR6/0ixqIvoTwTS+NA4R48JaFA=;
	b=31D/jQEnotQwR3mq4inFQs5He0fJgJh2wUTfStLuE8n4wSmxLMZqdpqSIu4xdsnqRbUY
	 pHpMtZqqmwnf9NXfITv8jBKKoUm0kHRl2z9LHEF8pSn6VsC+Bl9hbJ+VSs5SXTzsLWjZZ
	 gsZ7YTx1rNtdZqxG4rj+r0c7UYiVYSFYYutICOJiKBaXQL0yyJZfqZv193zCxAh/LW40n
	 +oMWTh1JEX9DTBa9uU3i6eylxo7roEfbaDq4GCP3nfTvCJHhwgzsd/IdMa2rcWGwU3aZM
	 82srUcv3wCAUr5EPbNQ57HOCnM4O/AzwAE6j+1js5XczilRk8QW0UQz+G/IXg4mBhew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfYEr4DF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C32606A325;
	Thu, 10 Dec 2026 15:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfYEr4DF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D5031F00A06;
	Thu, 10 Dec 2026 15:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916567;
	bh=g/leD15bgGtbQNTMuoR6/0ixqIvoTwTS+NA4R48JaFA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dfYEr4DF7lJ4EXgPhSS47Escu3eXJ/R37r608VqSGtj2XTa+JTqtQZDgsHHbLKgCr
	 NQyttStI8Xd+O/8q76PDR80TKoq2wEe8XZ6VgIe+1/NUwEuxFaMF80Rlfk3dDzJThe
	 /O3DGpUn0Jz77A10W1H0W0GGUoYcBTi5UJPRbutD34GudM+GQn/MrkUmr8OT+AriwX
	 u9BX8g9xQIhU0OGsdQJt8rxayfhvFjiGikrVfkGL/dsSvcSxzO9WmnZsLvSNlIxwxq
	 4Gg7F1ndItfrY/vscesRFp2EV1fUAa2D2Lt+b+NKz9x4xabuReFHq+ama1rR5PpM1B
	 0XJWc9kndQrGg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Dan Murphy <dmurphy@ti.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/5] Input: drv2665 - disable haptics work across suspend and resume
Date: Thu, 10 Dec 2026 15:28:31 +0000
Message-ID: <20261210152859.2691009-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210152859.2691009-1-lee@kernel.org>
References: <20261210152859.2691009-1-lee@kernel.org>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

drv2665_suspend() puts the device into standby and disables its
regulator without stopping haptics->work.  A pending or timer-scheduled
haptics worker can therefore execute I2C regmap transactions while the
chip is unpowered or the I2C bus is suspended, including when the input
device is inhibited.

Call disable_work_sync() unconditionally in drv2665_suspend() before
entering standby (re-enabling on suspend error) and call enable_work()
unconditionally in drv2665_resume() so the disable count always remains
balanced across suspend/resume cycles.

Fixes: 4d10da13467e ("Input: add TI drv2665 haptics driver")
Closes: https://sashiko.dev/#/bug/linux-c1b30f7c-1836-440f-8a6a-75ada49be7d5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/input/misc/drv2665.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/input/misc/drv2665.c b/drivers/input/misc/drv2665.c
index 90407f8797c7..3ade96308192 100644
--- a/drivers/input/misc/drv2665.c
+++ b/drivers/input/misc/drv2665.c
@@ -228,12 +228,15 @@ static int drv2665_suspend(struct device *dev)
 
 	guard(mutex)(&haptics->input_dev->mutex);
 
+	disable_work_sync(&haptics->work);
+
 	if (input_device_enabled(haptics->input_dev)) {
 		error = regmap_update_bits(haptics->regmap, DRV2665_CTRL_2,
 					   DRV2665_STANDBY, DRV2665_STANDBY);
 		if (error) {
 			dev_err(dev, "Failed to set standby mode\n");
 			regulator_disable(haptics->regulator);
+			enable_work(&haptics->work);
 			return error;
 		}
 
@@ -243,6 +246,7 @@ static int drv2665_suspend(struct device *dev)
 			regmap_update_bits(haptics->regmap,
 					   DRV2665_CTRL_2,
 					   DRV2665_STANDBY, 0);
+			enable_work(&haptics->work);
 			return error;
 		}
 	}
@@ -253,7 +257,7 @@ static int drv2665_suspend(struct device *dev)
 static int drv2665_resume(struct device *dev)
 {
 	struct drv2665_data *haptics = dev_get_drvdata(dev);
-	int error;
+	int error = 0;
 
 	guard(mutex)(&haptics->input_dev->mutex);
 
@@ -261,7 +265,7 @@ static int drv2665_resume(struct device *dev)
 		error = regulator_enable(haptics->regulator);
 		if (error) {
 			dev_err(dev, "Failed to enable regulator\n");
-			return error;
+			goto out;
 		}
 
 		error = regmap_update_bits(haptics->regmap, DRV2665_CTRL_2,
@@ -269,12 +273,13 @@ static int drv2665_resume(struct device *dev)
 		if (error) {
 			dev_err(dev, "Failed to unset standby mode\n");
 			regulator_disable(haptics->regulator);
-			return error;
+			goto out;
 		}
-
 	}
 
-	return 0;
+out:
+	enable_work(&haptics->work);
+	return error;
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(drv2665_pm_ops, drv2665_suspend, drv2665_resume);
-- 
2.56.1.987.g2ec0ab4260-goog

