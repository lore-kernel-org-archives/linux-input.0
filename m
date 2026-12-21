Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829828;
	b=V/UxG39m/P4hgCUE5UyKASPWfA3l9mh7bwaXxug3N/cAoPbm65wkVU7EO62Oidp9mWIb
	 mFEkZpFG+0NrA5jS/eg30KFMIUd3Tpg1lhfKuX+gZu1M6F/rlYZ/N8Mhuu/6W66u2iyJr
	 vPt3Mjsj4d0l2kX59dH20PfVuD6g1X+mOawQIWi4574WBPs9AAt5HOWXxFOUcY1PKR/dd
	 9V2Yc4hOYaNJtnaOMK/+zjFAcvVSl4sLKQL2hwnhqoaA9yo+DPqXIgYKK3m/3DTdX2OXy
	 O9/f18ZxiAiG9YX1UUJ2WW6CPY3mY4lS7b2vVuK4JiDoDvvYhppxS4m/GaFw/hhSyxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829828;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kRYjKBkrPENfI+yGelIh3/MfpaJJ+shjnX9CsFNnlwc=;
	b=DPYg9sR9s6LOObFe9dqfEGmGAjbOyMKyOY2I4MIAsvhGPofEmCkpApMTgf91jZq6hVWM
	 1GXXlD4bGlLBNOnQ5NefHV81mby8czuL+WxMuRPrMDDC+IoJluNqDIaYeCzNgoUJgYDpM
	 Bq8nvGsY0DpG1sDCPQq7omIAbBOL3HMt2EUcCqX3FUZXMhd9S3JCpP3VvQz4Kahl8bCdy
	 oOwRezA6MSL1N3NK6v8M1KvI9iU8NbnVMtcln7F9zo4opLQqaCCfeKDFRb6c7uIpil/+y
	 htf9iPXVQa6xr+nRRzky/dwFKNE4DrokzR/pDVTKg2dAC2WMUoUC/yk3IF4+1bxHxdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=A7jW7vh+;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C3A6606A680;
	Mon, 21 Dec 2026 05:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C3A6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=A7jW7vh+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=kRYjKBkrPENfI+yGelIh3/MfpaJJ+shjnX9CsFNnlwc=;
	b=A7jW7vh+WWE+J76sshaSACx3urn7Uwu5IY45myvDLTGgQ/y8IbCjVA1fw1rj6p
	J/5VGuW2oSYT0n8oY+46wNVoHZnsDDRMCLtOZjQNIowtX+PxdDmIDdwwZFF0/2a+
	xhoGYTwnjyT+ZoREyBXoti7AXamNjW7JF5SCfFTNR/4IY=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgBHOCDBtChr7fC9AA--.60704S2;
	Mon, 21 Dec 2026 13:10:25 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wC3ct25tChrL9MaAQ--.51439S5;
	Mon, 21 Dec 2026 13:10:25 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] HID: cougar: release cougar_udev_list_lock before
 devm_add_action_or_reset()
Date: Mon, 21 Dec 2026 13:10:06 +0800
Message-ID: <179782980660.186134.2055854985288383439@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgBHOCDBtChr7fC9AA--.60704S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxZryUtw47WF4DXr4xWrW7Arb_yoW5Gr4fpF
	4Fq3sxKrW2vr4kWr1DAryDC34ru3WkKFyYgry5G3s7ZanYy3WrKF1fta4vvFy5u3ykXrWq
	q3Wqqr4Fga1UZw7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkFb7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcvjeVCFs4IE7xkEbV
	WUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8E
	rcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVW8JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07U83ktUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYICGsn9OUbmAAAsZ

cougar_bind_shared_data() acquires cougar_udev_list_lock and invokes
devm_add_action_or_reset(..., cougar_remove_shared_data, cougar) while
still holding that mutex.  If devm_add_action_or_reset() fails to
allocate the devres action node, it synchronously invokes
cougar_remove_shared_data() -> kref_put() ->
cougar_release_shared_data(), which attempts to acquire
cougar_udev_list_lock again and self-deadlocks.

Release cougar_udev_list_lock right after binding cougar->shared and
before calling devm_add_action_or_reset().  The kref reference acquired
under the lock keeps the shared structure alive until the cleanup
action runs.

Fixes: 8e3cd9221c66 ("HID: cougar: Make use of the helper function devm_add_action_or_reset()")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/hid/hid-cougar.c | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/drivers/hid/hid-cougar.c b/drivers/hid/hid-cougar.c
index c8ae18f13223..dfb967a6117e 100644
--- a/drivers/hid/hid-cougar.c
+++ b/drivers/hid/hid-cougar.c
@@ -160,7 +160,6 @@ static int cougar_bind_shared_data(struct hid_device *hdev,
 				   struct cougar *cougar)
 {
 	struct cougar_shared *shared;
-	int error = 0;
 
 	mutex_lock(&cougar_udev_list_lock);
 
@@ -168,8 +167,8 @@ static int cougar_bind_shared_data(struct hid_device *hdev,
 	if (!shared) {
 		shared = kzalloc_obj(*shared);
 		if (!shared) {
-			error = -ENOMEM;
-			goto out;
+			mutex_unlock(&cougar_udev_list_lock);
+			return -ENOMEM;
 		}
 
 		kref_init(&shared->kref);
@@ -178,16 +177,10 @@ static int cougar_bind_shared_data(struct hid_device *hdev,
 	}
 
 	cougar->shared = shared;
-
-	error = devm_add_action_or_reset(&hdev->dev, cougar_remove_shared_data, cougar);
-	if (error) {
-		mutex_unlock(&cougar_udev_list_lock);
-		return error;
-	}
-
-out:
 	mutex_unlock(&cougar_udev_list_lock);
-	return error;
+
+	return devm_add_action_or_reset(&hdev->dev, cougar_remove_shared_data,
+					cougar);
 }
 
 static int cougar_probe(struct hid_device *hdev,

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

