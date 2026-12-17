Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546554;
	b=yLGtTunOUTvqoAP1D7bAOCart0pXgnJPpL7giV6e+AXKBppwfBbsnWfyHrAiN/uJgBC1
	 KWMUW2nmoqRGF7kkAnCbmQjjvqUy8mSSsQSzsXQEcaAHkHDqgHK+TTwV30vY+5+myUZRW
	 uTkv4mBA/LNoXrokAW8xPCkK50uffmnpTDXuVLMUqb4vQVzvsgaU27pn4LWDdYHazNzqV
	 LGdCTodeSr103j7D5BpeqB73GjUsAdbqJ0bxSgW9TtMZRDKDlqHLo3/BuDk0wMqBmzeb1
	 I2EvBXXNZLN2W4ezfbFloSZAgwNVRhaJ3Xa4sYpkHYXYYgsZzyKRNvhlH2I+kKGY0Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546554;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=NP4I2wxu26u/VMZtxpJLWJXGMgPBJIyaQtO5DZh0aKg=;
	b=lw2YcHKhzmMxxOjsNyMnonFmR4hszyi+hiI/v8OyoE8WvlBLJ84KotOIBq1MZD4D8Pg2
	 nKT0PY7Sq/1NossS9lIGIK8REe5nWm9ZyA4mda/myourSkEzb2Ck/HyZ75Woqbg6Qz17o
	 2Ob2UvKgowos8JPcGIkDaD8tcERLLhDF7nSzEFPAI6ExtljrTZV6qHbqNxpwHo0bST2Ew
	 fSzwrfiNEqPBES9n4m4RUFWyGtdyaZ+oqNlwBIdsfT7mC/Sa0msbvoyj9+sNEdxgzD28r
	 nKF4XA1IcNaDOd+/1gv3UVkx3gIQ0bjEQzAqibNrgIGA2jzvGepv1fGa1vKxQ8QInhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BAG/+jtt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE6D5606A683;
	Thu, 17 Dec 2026 22:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAG/+jtt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE8361F000D9;
	Thu, 17 Dec 2026 22:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797546553;
	bh=NP4I2wxu26u/VMZtxpJLWJXGMgPBJIyaQtO5DZh0aKg=;
	h=Date:From:To:cc:Subject;
	b=BAG/+jttzLIruVbGcwAEdhGkSVsljZt7AU+baYlE/qvEU10P2VpWMm5oPVxE7Eu0N
	 al8pkd7c7ATu7M4hfX9ASp4t+uMr1yqsJuNS4LpBeS2APuqFVwBUWXLZa+ygnN76pk
	 DJXKs5iP5VwUub6o9RJAq1V6D/9upXP6YUGx2cz2iAS5awsMuN450TbKjrpmrBG1l0
	 KvCkYppJ4qvvO4u+q5j4CxzQM5M8Q7Rto66OBmbCLsswRywH5P6oYAr9gFDCQcPU8w
	 Fsx3XWiQWuYYQT7ZBxW75JqAVDObdel635m6qaG8s0STFKuAWg/NBRvIOaFLMcneVh
	 xIJ3L/dp8Oupg==
Date: Thu, 17 Dec 2026 23:29:10 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: linux-input@vger.kernel.org
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org
Subject: [PATCH] HID: core: fix divide error in hid_calculate_multiplier()
Message-ID: <153s6850-0r15-7oo8-1r6n-nppsnsr25592@xreary.bet>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

A report descriptor containing Logical Min 0 and Logical Max 0xffffffff 
would make (lmax - lmin) evaluate to -1, and a device reporting 0x80000000 
for the Resolution Multiplier would then trigger INT_MIN / -1, which would 
e.g. trap on x86 as idiv can't represent the result and would yield #DE. 

Some other architectures would deal with it with more grace, but at the 
end of the day it's still undefined C.

No sane device would report such values, so this is a fix for hypothetical 
broken device.

Fix it by doing the calculation in 64 bits.

Fixes: 5a4abb36f312 ("HID: core: process the Resolution Multiplier")
Signed-off-by: Jiri Kosina <jkosina@suse.com>
---
 drivers/hid/hid-core.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index 32b3c11a7ce6..50953973207b 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -18,6 +18,7 @@
 #include <linux/init.h>
 #include <linux/kernel.h>
 #include <linux/list.h>
+#include <linux/math64.h>
 #include <linux/mm.h>
 #include <linux/spinlock.h>
 #include <linux/unaligned.h>
@@ -1090,12 +1091,12 @@ EXPORT_SYMBOL_GPL(hid_validate_values);
 static int hid_calculate_multiplier(struct hid_device *hid,
 				     struct hid_field *multiplier)
 {
-	int m;
-	__s32 v = *multiplier->value;
-	__s32 lmin = multiplier->logical_minimum;
-	__s32 lmax = multiplier->logical_maximum;
-	__s32 pmin = multiplier->physical_minimum;
-	__s32 pmax = multiplier->physical_maximum;
+	s64 m;
+	s64 v = *multiplier->value;
+	s64 lmin = multiplier->logical_minimum;
+	s64 lmax = multiplier->logical_maximum;
+	s64 pmin = multiplier->physical_minimum;
+	s64 pmax = multiplier->physical_maximum;
 
 	/*
 	 * "Because OS implementations will generally divide the control's
@@ -1110,7 +1111,7 @@ static int hid_calculate_multiplier(struct hid_device *hid,
 	 * Handling the unit exponent is left as an exercise to whoever
 	 * finds a device where that exponent is not 0.
 	 */
-	m = ((v - lmin)/(lmax - lmin) * (pmax - pmin) + pmin);
+	m = div64_s64(v - lmin, lmax - lmin) * (pmax - pmin) + pmin;
 	if (unlikely(multiplier->unit_exponent != 0)) {
 		hid_warn(hid,
 			 "unsupported Resolution Multiplier unit exponent %d\n",
@@ -1119,7 +1120,7 @@ static int hid_calculate_multiplier(struct hid_device *hid,
 
 	/* There are no devices with an effective multiplier > 255 */
 	if (unlikely(m == 0 || m > 255 || m < -255)) {
-		hid_warn(hid, "unsupported Resolution Multiplier %d\n", m);
+		hid_warn(hid, "unsupported Resolution Multiplier %lld\n", m);
 		m = 1;
 	}
 

-- 
Jiri Kosina
SUSE Labs

