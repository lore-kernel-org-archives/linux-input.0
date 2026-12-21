Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857791;
	b=m3we+Uy/4lCD9Z3KZWcuZPV2kmY8+2LUSTSGq7MkjIRtV0KSIYRqE5GPd2FmCKbTMCIz
	 bTJ83HmZLTQl3AqdXXnGFsCMevpM1Fgi98zhLJOQ+HM39BFt/YaQuWxcSIkq1xUjBnimp
	 P5gpjG/c5ZSV1RgCwfqauiYuOSVQZ7FMnZ71KlfoGjdHyYorKsRFzELwNWhGbGKdMRhuS
	 TIXqCAKb/9u65kGDSCfw3hTt3TowtfWFpz8b0lnJLScX64/klTDIPFs//2hxbQ6UkEyxz
	 zD2Dm4SjLao+WA3nvcwyOfvvhy61slMq/+6fL33539/c63zR9q+nm3kFbIPzakBXfZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857791;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=xb8As7RNXmXZ5F+9CiMAfAsbCMJZJb8l+Mt4fjb2zDI=;
	b=UnOEPKL7o5Op1S8NbHQtR9Brb1SwQf24u04xTfEgdZhHIr98DZbI/6T4SzMgXR1Kv0Hm
	 uC1yL8pj5+DedWQgUQj6C+LmIvCInoEXDBOOLImd1Kq+q2ajdQ9xn39Zb87Ost7ux5jHN
	 JzkTp1a/86XTecezvE+uP40J9IHJM9IyLRzZ6iRZBNqEXflcN96p6VZRXN1qxW+HMNJu7
	 dIB9oF2POgSUQfK70+EAVLdVMQoU8Q1NmytTrNOIZI7em9eM/wb4E9r3wRU2XL8pM/nPK
	 oUcgDyuUwHJdCROHd3hLCtWfh86mSyVMN+kifSx7G2xElTwLwmcEedZQTNzu5fzKV5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=OgnkMkj7;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F096606A335;
	Mon, 21 Dec 2026 12:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F096606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=OgnkMkj7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=xb8As7RNXmXZ5F+9CiMAf
	AsbCMJZJb8l+Mt4fjb2zDI=; b=OgnkMkj7ohCBf3aNMdUXuBNlCWlhoWpYCfwmQ
	FYHe+CV/sEFPNdTt3vLpgRPaNq63V2hCW5yuqecZJQa8AjkVYgwx58zvzeIf6pzB
	VfUan+eTl6ulC31NE21y9eHGwu8fYjjPXwwbHp2NqYmL2K7sQuYUUgDDaAhJhz14
	iEKB/4=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgDXhh78ISlrMZu+AA--.43061S2;
	Mon, 21 Dec 2026 20:56:28 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAHtFnxISlrhXMxAQ--.46896S4;
	Mon, 21 Dec 2026 20:56:27 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] HID: cougar: register devm action before taking
 cougar_udev_list_lock
Date: Mon, 21 Dec 2026 20:56:11 +0800
Message-ID: <179785777146.243232.6783060588745540473@whu.edu.cn>
In-Reply-To: <179782980660.186134.2055854985288383439@whu.edu.cn>
References: <179782980660.186134.2055854985288383439@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgDXhh78ISlrMZu+AA--.43061S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxZryUtw43uFWDGw17Zw4Dtwb_yoW5GFWxpr
	WFg3sxKrW2vr1kWr4kAryUGa4rW3W8KF4Y9ryrW347Zws3K3WfKF17t3Wqva45u3y8X3yq
	qwn2qw4jgF1UZw7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkFb7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcvjeVCFs4IE7xkEbV
	WUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8E
	rcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07U83ktUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUICGsn9bQ3XAAAsh

cougar_bind_shared_data() acquires cougar_udev_list_lock and invokes
devm_add_action_or_reset(..., cougar_remove_shared_data, cougar) while
still holding that mutex.  If devm_add_action_or_reset() fails to
allocate the devres action node, it synchronously invokes
cougar_remove_shared_data() -> kref_put() ->
cougar_release_shared_data(), which attempts to acquire
cougar_udev_list_lock again and self-deadlocks.

Register devm_add_action_or_reset() before acquiring
cougar_udev_list_lock and before allocating or publishing shared data.
If devm_add_action_or_reset() fails, cougar->shared is still NULL so
cougar_remove_shared_data() is a safe no-op; if allocation under the lock
later fails, cougar->shared remains NULL when the registered cleanup
action runs.

Fixes: 8e3cd9221c66 ("HID: cougar: Make use of the helper function devm_add_action_or_reset()")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

Thank you for the feedback on v1.  Here is v2 addressing the review
comments.  Please let me know if you have any further suggestions.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

Changes in v2:
- Register devm_add_action_or_reset() before acquiring
  cougar_udev_list_lock rather than after publishing shared onto
  cougar_udev_list and setting cougar->shared, avoiding a window where a
  concurrently probing sibling interface or raw event handler can observe
  shared data before devm registration succeeds.
 drivers/hid/hid-cougar.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/hid/hid-cougar.c b/drivers/hid/hid-cougar.c
index c8ae18f13223..c9a5da1bda29 100644
--- a/drivers/hid/hid-cougar.c
+++ b/drivers/hid/hid-cougar.c
@@ -160,7 +160,12 @@ static int cougar_bind_shared_data(struct hid_device *hdev,
 				   struct cougar *cougar)
 {
 	struct cougar_shared *shared;
-	int error = 0;
+	int error;
+
+	error = devm_add_action_or_reset(&hdev->dev,
+					 cougar_remove_shared_data, cougar);
+	if (error)
+		return error;
 
 	mutex_lock(&cougar_udev_list_lock);
 
@@ -179,12 +184,6 @@ static int cougar_bind_shared_data(struct hid_device *hdev,
 
 	cougar->shared = shared;
 
-	error = devm_add_action_or_reset(&hdev->dev, cougar_remove_shared_data, cougar);
-	if (error) {
-		mutex_unlock(&cougar_udev_list_lock);
-		return error;
-	}
-
 out:
 	mutex_unlock(&cougar_udev_list_lock);
 	return error;

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

