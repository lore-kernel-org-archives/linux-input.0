Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547609;
	b=C4nh186ui2yunfHzlD5CxZALhymvKXAwlm54WAqOrM9ctVMrPYcewkUmASgZaJn1lYjy
	 8K9a+HW51VXCPEgZmUD7OXWqICiJNT1cXIYpDPl18A9AYVQrgEvN7znq3pyHOLe2PXXP1
	 F7JKfX1RlXvhp4sWEtznqxJYRcEChASn2uj9kBjhaF7A51+MfV3BkZLUlGq693aEwjm91
	 oWMIcsJmqHivLZpSE4h/LkLu9J/ifo1yalmWftmLNS2jVyhrqREJkBuIJ5MN9EKE9/PXk
	 MrKfztR7TU34oLDzHG/kq7Qh8XxZBfEhf5ihm+SILB+PS/shwE3jZqMG9lsvxswDQhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547609;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=F1gtBBVgOcl6p8C/d+KR6VkHd0ciNSEmvGZm+A9DUWo=;
	b=czxp/FIet3LK4/qc43ZEyISWrtJ9o7bLaj7eGdTrxhALYF0ANHShc2ocWWozd8PxWjrB
	 MyELEN+q2EjXpMGffMl86lQ8DcLQbd62hyrwntTn4sihwLJQl1USmPPTjjrkHT2Ty9HKw
	 GglhA/LbzmI/j6DRv6VWSB4DGaKVj+Kt82uKQe8nGhXi+KLK1ch8JtSPyLjTfQVxu0Gz8
	 R98OLaqiMU3d7G+KOEy1E93xGTlaZgrPIL2Q+4elETQ5pS/iESO+S16AAsz/oUjZ+B6nk
	 m+8mM70D3mQaYXB3UYZjX9+2qozo/uMC1Y1zfkHwHFyeTAr8Rto64HZP0o8kUq/W16A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Afq/VWly";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE355606A31D;
	Thu, 17 Dec 2026 22:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Afq/VWly
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C65401F000D9;
	Thu, 17 Dec 2026 22:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547609;
	bh=F1gtBBVgOcl6p8C/d+KR6VkHd0ciNSEmvGZm+A9DUWo=;
	h=Date:From:To:cc:Subject;
	b=Afq/VWlyM1U8fPwOZblYO9vqWeqmA/aFpJW9DkmH2uXGKLGwzU2heghkd+QBCu6V/
	 UR/dkWc5u8YLSnQo1LsdH2p+3JqNNk2B3wQSxkvzSOC5yMUZ4oCe8f1LJNKddfdPEc
	 nahRFuiqHz2+ezd+zfeDVMZnLZKF7KvXYkdsiQm/THDzk0J6gE46ZUWVXOFfraLu1Z
	 wFkUkCeR+RhQ9bNYaj/iF75q16yCWvEmTHbZhh6G4E1tvEJlkzwGcQ6oiBJZB/K41b
	 dSkQsMByRP2N2AwAOr7S2mzM/MtiyxE/JXB3OhVUZEy+2Nq2sTstl9sqR2RqH6P7yu
	 q6RmdjUac03mg==
Date: Thu, 17 Dec 2026 23:46:46 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: linux-input@vger.kernel.org
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org
Subject: [PATCH v2] HID: core: fix division error and overflow in
 hid_calculate_multiplier()
Message-ID: <202oo4po-43nr-6npr-2s14-294pq3p3q2r3@xreary.bet>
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

v1 -> v2:
- Use check_mul_overflow() and check_add_overflow() so that the
  multiplication and addition can't overflow s64 either, as physical
  min/max are not bounded. Fall back to a multiplier of 1 in that case.
  (Reported by Sashiko)

 drivers/hid/hid-core.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index 32b3c11a7ce6..997b98081751 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -18,6 +18,8 @@
 #include <linux/init.h>
 #include <linux/kernel.h>
 #include <linux/list.h>
+#include <linux/math64.h>
+#include <linux/overflow.h>
 #include <linux/mm.h>
 #include <linux/spinlock.h>
 #include <linux/unaligned.h>
@@ -1090,12 +1092,12 @@ EXPORT_SYMBOL_GPL(hid_validate_values);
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
@@ -1110,7 +1112,11 @@ static int hid_calculate_multiplier(struct hid_device *hid,
 	 * Handling the unit exponent is left as an exercise to whoever
 	 * finds a device where that exponent is not 0.
 	 */
-	m = ((v - lmin)/(lmax - lmin) * (pmax - pmin) + pmin);
+	if (check_mul_overflow(div64_s64(v - lmin, lmax - lmin), pmax - pmin, &m) ||
+	    check_add_overflow(m, pmin, &m)) {
+		hid_warn(hid, "unsupported Resolution Multiplier\n");
+		return 1;
+	}
 	if (unlikely(multiplier->unit_exponent != 0)) {
 		hid_warn(hid,
 			 "unsupported Resolution Multiplier unit exponent %d\n",
@@ -1119,7 +1125,7 @@ static int hid_calculate_multiplier(struct hid_device *hid,
 
 	/* There are no devices with an effective multiplier > 255 */
 	if (unlikely(m == 0 || m > 255 || m < -255)) {
-		hid_warn(hid, "unsupported Resolution Multiplier %d\n", m);
+		hid_warn(hid, "unsupported Resolution Multiplier %lld\n", m);
 		m = 1;
 	}
 
-- 
Jiri Kosina
SUSE Labs

