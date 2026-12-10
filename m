Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916574;
	b=q46Gc3qpaAgWCQgUFjYqbu3zQZCZGJXq1kY6Yp7fKmfKMm6jhE7923+4W2T+UkTH5/4X
	 uzoiN6lUru6JBu6o/nu/7wDArYNa26+SS6bnvRYaj4s4q4zr1aV8iGylSrgCGcGyMm56X
	 cFxgNinPJXkzcvlKD5QnNp+ttP42gA+4DLYeCAUeksAIVbON/5KK+M3Tc1l5dAAxwRkuJ
	 9NbFjGRBFvsho2/VtSKG7Cef/vQu9zybhhOnKxU/UHTkkamLzMhZxrwi+1lkWJm1AExVu
	 +rwrpBqp3JVn6KwhycL7gs85XI9eocB41qHQTwdaF8ZzmR9Ec+xq+w0Z+7+4BWZ0jkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916574;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pr30Ls4cxwP70U4siUprFdMKqJ4xQ5PzCQPYsCNJkWE=;
	b=RVv/wnI7whSIgO1cP+QUEsV1SGiFYRBDJu1T9gvzIizrFLu2iLCSCZ6BOnCke0Z4Imqy
	 MopyXYjEeGKSQsJSf8AK/BQqDbpq6oyc7D5kT9EUjWhh7eEV/QT4AGEQYRloyr6lnGl+L
	 N785IiA8ypoqwEem2BgUNTxGYTv2IIO2ba7f6TffqMtr6UOSP2YWUus5rhnTmdTB2Lhug
	 PSlKJ8ZcKdJbt3bQ5iqq20HlnVZADD/DoSoFXeFmmsRb1KVuMyQ9RgAhwSvl08//kVt98
	 3DGTRSyA4BEx3pDeSOH0CDvG2wlsnLqCPmjw9JDxIU45UHd4vhuXt3V/vLGdTN8H6CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khFK9lVE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9AF606A32D;
	Thu, 10 Dec 2026 15:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khFK9lVE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28ED41F0092B;
	Thu, 10 Dec 2026 15:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916574;
	bh=pr30Ls4cxwP70U4siUprFdMKqJ4xQ5PzCQPYsCNJkWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=khFK9lVEYUiyBENhI2wyJjeZdJ4KUGoBjoiwJASHmgz42yRzA4RGcMjnG5hexYMV7
	 vOOCKpEVKC5dCbf3C6MKFznCss7Y0j/OBzO2crrYtiZD6u70u7hqXvvmrX6mt0OQtl
	 kC8t4ABykf2Raop/S0CLU+i+ixRnCBFVwKKnDm2yKk+HEhVXRb23euLAtdFZTgDLNs
	 ZOI012E+GDyNop4OcbxWmowSlgTpJ/TPpUvx6NpZ13wqz1sQdee4IUYISaEJ53KhCY
	 CBPXt1C7SQyCaLSQ1Cz+Xs+1qTvlQHSEpDISdZ2dEcTvknzztPWIOTS2BJBg9X1mqN
	 dhuZvVHZ+Q9RA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Dan Murphy <dmurphy@ti.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 4/5] Input: drv2667 - disable haptics work across suspend and resume
Date: Thu, 10 Dec 2026 15:28:32 +0000
Message-ID: <20261210152859.2691009-5-lee@kernel.org>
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

drv2667_suspend() puts the device into standby and disables its
regulator without stopping haptics->work.  A pending or timer-scheduled
haptics worker can therefore execute I2C regmap transactions while the
chip is unpowered or the I2C bus is suspended, including when the input
device is inhibited.

Call disable_work_sync() unconditionally in drv2667_suspend() before
entering standby (re-enabling on suspend error) and call enable_work()
unconditionally in drv2667_resume() so the disable count always remains
balanced across suspend/resume cycles.

Fixes: 1c24622572d6 ("Input: add support for the DRV2667 haptic driver")
Closes: https://sashiko.dev/#/bug/linux-b8ddefd2-393d-487e-8c76-2dbc5ef46b64
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/input/misc/drv2667.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/input/misc/drv2667.c b/drivers/input/misc/drv2667.c
index 18cf689d7ef7..3326aeb9874e 100644
--- a/drivers/input/misc/drv2667.c
+++ b/drivers/input/misc/drv2667.c
@@ -405,12 +405,15 @@ static int drv2667_suspend(struct device *dev)
 
 	guard(mutex)(&haptics->input_dev->mutex);
 
+	disable_work_sync(&haptics->work);
+
 	if (input_device_enabled(haptics->input_dev)) {
 		error = regmap_update_bits(haptics->regmap, DRV2667_CTRL_2,
 					   DRV2667_STANDBY, DRV2667_STANDBY);
 		if (error) {
 			dev_err(dev, "Failed to set standby mode\n");
 			regulator_disable(haptics->regulator);
+			enable_work(&haptics->work);
 			return error;
 		}
 
@@ -420,6 +423,7 @@ static int drv2667_suspend(struct device *dev)
 			regmap_update_bits(haptics->regmap,
 					   DRV2667_CTRL_2,
 					   DRV2667_STANDBY, 0);
+			enable_work(&haptics->work);
 			return error;
 		}
 	}
@@ -430,7 +434,7 @@ static int drv2667_suspend(struct device *dev)
 static int drv2667_resume(struct device *dev)
 {
 	struct drv2667_data *haptics = dev_get_drvdata(dev);
-	int error;
+	int error = 0;
 
 	guard(mutex)(&haptics->input_dev->mutex);
 
@@ -438,7 +442,7 @@ static int drv2667_resume(struct device *dev)
 		error = regulator_enable(haptics->regulator);
 		if (error) {
 			dev_err(dev, "Failed to enable regulator\n");
-			return error;
+			goto out;
 		}
 
 		error = regmap_update_bits(haptics->regmap, DRV2667_CTRL_2,
@@ -446,12 +450,13 @@ static int drv2667_resume(struct device *dev)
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
 
 static DEFINE_SIMPLE_DEV_PM_OPS(drv2667_pm_ops, drv2667_suspend, drv2667_resume);
-- 
2.56.1.987.g2ec0ab4260-goog

