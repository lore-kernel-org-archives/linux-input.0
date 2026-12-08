Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690390;
	b=zPnvY5w8j0l/U8eY7EGC/iMsCYeu2SYzgftEUPBH2yxvrJ3w9wojIJ3uuwLyYrlhAy26
	 3hmHgdHRg47UEqz6bLkEnG9Mpo6CKsPyZ8j2/pjtCM00HWC45I+j0VIqZdDHdjDzW09UZ
	 ISyTUiSpQoGjLo8LQgxc6vSnRyDlSGpBNWup5rNQSiDGbIIDWWMHMEadepwbKcDp6enBM
	 TvTTV7z65brOYZnWqgUgYx7cgMdGLyDUEvzrV+E1WHIa7sjWDKtjaHrgODY5s6eZ20Vj8
	 UDQ7kxl2K4rlAeg+gMCaKL8wVHBQhLxIWt53aEv4UXK+mRAM6yLjrHHiR1fuBJ++ItA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690390;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=3RfqxDw4k4rvUloOfy5ZQ62BjIJXCrRLiDs1tkRWobE=;
	b=sIZ8dwki0RwYU+sfM0eUS80CD5iGXtggp9EDbg4AuNcjslUFUx/S9Kd0V0xC7OF+WbRJ
	 TRzE9FX8sCqh8C7F3R55xFHaNtCeEi3WkgJWoR3X/KuLsUYKnLuLNLAn78EPXF6/1at1C
	 5m6gGmmtOUeRJgTrFNscfC05naxF99V8tftwjP8U1THzXM3J5OuvmnWq3hDYI4/ZUVOsR
	 yi9GIsHnBzHaF0VFuuBbN73u00DlNvpwh7bmVY7G7yH5j2YGAHwdl6ppIByF3Z6WvuCM8
	 zPV5AaVkLZGFeO81+McbtQwKpEvc0NDTnmTKw3aUfsaVLwENrmzLyP8Z0G7iL1idzvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="jn/HrQif";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63D97606A335;
	Tue,  8 Dec 2026 00:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D97606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=jn/HrQif
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=3RfqxDw4k4rvUloOfy5ZQ62BjIJXCrRLiD
	s1tkRWobE=; b=jn/HrQifIQtRp/afM55LM1ZPMSrOTqjOCgvRN6M/8SATyDqZiA
	FjsMNIWUYfEoIHxGki+2CRVv6Ij8tNg/pBsaPUbxK56/s9ZNDeTQqeIPk974l87S
	qM94ZH33+nUxHfHxVEIzv5hBATmE7B444/l4Ag1zn5R+coHwk6kKqVehI=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgB39DjKURdrAco6AQ--.1643S8;
	Tue, 08 Dec 2026 08:39:46 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: dmitry.torokhov@gmail.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zeknes0202@163.com,
	26rote@gmail.com
Subject: [PATCH v5 6/6] Input: aw86927 - stop playback over suspend, close and shutdown
Date: Tue,  8 Dec 2026 08:39:38 +0800
Message-ID: <20261208003938.641444-7-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208003938.641444-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261208003938.641444-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgB39DjKURdrAco6AQ--.1643S8
X-Coremail-Antispam: 1UD129KBjvJXoWxtrWrJw1xZr4Dtr1Dtw4Utwb_yoW3Gw1Dpa
	98Ca4YyrZ8XrW2gwn8Kr12vr1akwn7KwsIyF9rW3W3tasxX3y8KFn5tw4jyF15JrWkGa15
	Ja1vqFWUur4UAFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2
	z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2
	IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4U
	McvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x0262kKe7AKxVWUtVW8Zw
	CF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j
	6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64
	vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_
	Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUgebkDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREOB2sV8CO1HgA+sh

Playback is not stopped across system sleep, device close and shutdown:
an effect that is being played when the system suspends keeps the chip
driving the actuator, a memless effect whose timer fires around close()
restarts playback on a device nobody has open, and nothing holds the chip
in reset on shutdown or unbind.

Park the chip in standby on suspend, refuse new effects while the device
is closed or suspended, and assert reset on shutdown. The work item is
drained from a devres action so it also runs on unbind, where
input_close_device() is skipped for an inhibited device and the memless
effect timer can queue play_work again; that action also covers shutdown.

Suspend parks the chip in standby without asserting reset, and resume
only clears the suspend flag: the chip is left in standby with its SRAM
initialised, which is the state probe leaves it in. Shutdown asserts
reset without a separate stop.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 drivers/input/misc/aw86927.c | 110 ++++++++++++++++++++++++++++++++---
 1 file changed, 102 insertions(+), 8 deletions(-)

diff --git a/drivers/input/misc/aw86927.c b/drivers/input/misc/aw86927.c
index a073c0997..87bb4d604 100644
--- a/drivers/input/misc/aw86927.c
+++ b/drivers/input/misc/aw86927.c
@@ -14,6 +14,7 @@
 #include <linux/i2c.h>
 #include <linux/input.h>
 #include <linux/module.h>
+#include <linux/pm.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
 #include <linux/types.h>
@@ -199,6 +200,8 @@ struct aw86927_data {
 	struct i2c_client *client;
 	struct regmap *regmap;
 	struct gpio_desc *reset_gpio;
+	bool suspended;
+	bool enabled;
 	u16 level;
 };
 
@@ -363,22 +366,26 @@ static int aw86927_haptics_play(struct input_dev *dev, void *data, struct ff_eff
 	struct aw86927_data *haptics = input_get_drvdata(dev);
 	int level;
 
+	/* A queued effect would restart playback that close() already stopped. */
+	if (READ_ONCE(haptics->suspended) || !READ_ONCE(haptics->enabled))
+		return 0;
+
 	level = effect->u.rumble.strong_magnitude;
 	if (!level)
 		level = effect->u.rumble.weak_magnitude;
 
 	/* If level does not change, don't restart playback */
-	if (haptics->level == level)
+	if (READ_ONCE(haptics->level) == level)
 		return 0;
 
-	haptics->level = level;
+	WRITE_ONCE(haptics->level, level);
 
 	schedule_work(&haptics->play_work);
 
 	return 0;
 }
 
-static int aw86927_play_sine(struct aw86927_data *haptics)
+static int aw86927_play_sine(struct aw86927_data *haptics, u16 level)
 {
 	int err;
 
@@ -419,7 +426,8 @@ static int aw86927_play_sine(struct aw86927_data *haptics)
 	if (err)
 		return err;
 
-	err = regmap_write(haptics->regmap, AW86927_PLAYCFG2_REG, haptics->level * 0x80 / 0xffff);
+	err = regmap_write(haptics->regmap, AW86927_PLAYCFG2_REG,
+			   level * 0x80 / 0xffff);
 	if (err)
 		return err;
 
@@ -431,12 +439,30 @@ static int aw86927_play_sine(struct aw86927_data *haptics)
 	return 0;
 }
 
+static int aw86927_open(struct input_dev *input)
+{
+	struct aw86927_data *haptics = input_get_drvdata(input);
+
+	WRITE_ONCE(haptics->enabled, true);
+
+	return 0;
+}
+
 static void aw86927_close(struct input_dev *input)
 {
 	struct aw86927_data *haptics = input_get_drvdata(input);
 	struct device *dev = &haptics->client->dev;
 	int err;
 
+	/* Stop accepting effects before draining the work: the memless effect
+	 * timer runs from a softirq and would requeue play_work after a bare
+	 * level clear.  input core holds input_dev->mutex in close().
+	 */
+	scoped_guard(spinlock_irq, &input->event_lock) {
+		WRITE_ONCE(haptics->enabled, false);
+		WRITE_ONCE(haptics->level, 0);
+	}
+
 	cancel_work_sync(&haptics->play_work);
 
 	err = aw86927_stop(haptics);
@@ -449,10 +475,11 @@ static void aw86927_haptics_play_work(struct work_struct *work)
 	struct aw86927_data *haptics =
 		container_of(work, struct aw86927_data, play_work);
 	struct device *dev = &haptics->client->dev;
+	u16 level = READ_ONCE(haptics->level);
 	int err;
 
-	if (haptics->level)
-		err = aw86927_play_sine(haptics);
+	if (level)
+		err = aw86927_play_sine(haptics, level);
 	else
 		err = aw86927_stop(haptics);
 
@@ -795,6 +822,18 @@ static int aw86927_detect(struct aw86927_data *haptics)
 	return 0;
 }
 
+static void aw86927_reset(void *data)
+{
+	struct aw86927_data *haptics = data;
+
+	/* Drain the worker before the regmap can go away: on unbind this also
+	 * runs from devres, where input_close_device() may have been skipped
+	 * (inhibited device) and the timer can have queued the work again.
+	 */
+	disable_work_sync(&haptics->play_work);
+	gpiod_set_value_cansleep(haptics->reset_gpio, 1);
+}
+
 static int aw86927_probe(struct i2c_client *client)
 {
 	struct aw86927_data *haptics;
@@ -823,6 +862,16 @@ static int aw86927_probe(struct i2c_client *client)
 		return dev_err_probe(haptics->dev, PTR_ERR(haptics->reset_gpio),
 				     "Failed to get reset gpio\n");
 
+	/* The work item must exist before the devres action below: any later
+	 * probe failure makes devres call aw86927_reset(), which drains
+	 * play_work.
+	 */
+	INIT_WORK(&haptics->play_work, aw86927_haptics_play_work);
+
+	err = devm_add_action_or_reset(haptics->dev, aw86927_reset, haptics);
+	if (err)
+		return err;
+
 	/* Hardware reset */
 	aw86927_hw_reset(haptics);
 
@@ -860,9 +909,8 @@ static int aw86927_probe(struct i2c_client *client)
 	if (err)
 		return dev_err_probe(haptics->dev, err, "Failed to request threaded irq\n");
 
-	INIT_WORK(&haptics->play_work, aw86927_haptics_play_work);
-
 	haptics->input_dev->name = "aw86927-haptics";
+	haptics->input_dev->open = aw86927_open;
 	haptics->input_dev->close = aw86927_close;
 
 	input_set_drvdata(haptics->input_dev, haptics);
@@ -894,6 +942,50 @@ static int aw86927_probe(struct i2c_client *client)
 	return 0;
 }
 
+static void aw86927_shutdown(struct i2c_client *client)
+{
+	struct aw86927_data *haptics = i2c_get_clientdata(client);
+
+	aw86927_reset(haptics);
+}
+
+static int aw86927_suspend(struct device *dev)
+{
+	struct aw86927_data *haptics = dev_get_drvdata(dev);
+	int err;
+
+	guard(mutex)(&haptics->input_dev->mutex);
+
+	/* Block events from the memless effect timer before draining the work. */
+	scoped_guard(spinlock_irq, &haptics->input_dev->event_lock)
+		haptics->suspended = true;
+
+	cancel_work_sync(&haptics->play_work);
+	err = aw86927_stop(haptics);
+
+	scoped_guard(spinlock_irq, &haptics->input_dev->event_lock) {
+		if (err)
+			haptics->suspended = false;
+		else
+			WRITE_ONCE(haptics->level, 0);
+	}
+
+	return err;
+}
+
+static int aw86927_resume(struct device *dev)
+{
+	struct aw86927_data *haptics = dev_get_drvdata(dev);
+
+	guard(mutex)(&haptics->input_dev->mutex);
+	guard(spinlock_irq)(&haptics->input_dev->event_lock);
+	haptics->suspended = false;
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(aw86927_pm_ops, aw86927_suspend, aw86927_resume);
+
 static const struct of_device_id aw86927_of_id[] = {
 	{ .compatible = "awinic,aw86927" },
 	{ /* sentinel */ }
@@ -905,8 +997,10 @@ static struct i2c_driver aw86927_driver = {
 	.driver = {
 		.name = "aw86927-haptics",
 		.of_match_table = aw86927_of_id,
+		.pm = pm_sleep_ptr(&aw86927_pm_ops),
 	},
 	.probe = aw86927_probe,
+	.shutdown = aw86927_shutdown,
 };
 
 module_i2c_driver(aw86927_driver);
-- 
2.53.0

