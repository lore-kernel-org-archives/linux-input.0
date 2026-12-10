Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914058;
	b=dcy8s+azG+zKA4YCChbeL2qPOcoVlZF2vltNLoWajncguW4nwEpNJut8zdbtQ894kBnv
	 0ilmadxm5vGknBmS0TjJ86UUxcXfXr9nWT4KWRxdvsnpVtrPVYYdzayYVDP5nt/fnv0/u
	 mCwLSAT1uCMF8WVU9/8kE4uc7X589zwcDHUSZk8NfftMtiPvaB3FyrU5SbZreO5fwm4+E
	 N6g/IoMHd1SAcZ2+EqDKj4OZvNGVs6njp/xR/0v3RelXe1Yp7aymgSB0LQ+lkoWXbWteq
	 wLloHA9mvA0nczw4+WlUlCKF/y/ngCNr/IvHGPx8MKnmJ4m48BVf8ccTepIm66IhrZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nJChafmnsT+Uhes8RWicesFFjXS8HuqEG9ZU8n3ikDE=;
	b=DaR9DWKFPDPAYRoBEjV9e8ed9TjYmfzOLmKvqPYC2fNYXTHS3OGQrDJNvxpy1xElnr0t
	 d78cUsj4fkMRDAvX9J4y2icE0fzyD5BwUFcKr32uNe20gzaafU+9MNNBKtQwVd3ir9fMX
	 1O1zicMUxGbHer5JojCtEiRNJrPBiQg3YuoNAXew3GlJHUsji7uLHnEZr1LEZLbTON5kN
	 kTv+n18mSs20tvH6OFxNazu7Fuf7Cl6XD5IKog4Gphzkd3H2brRA1sgUB4KAPODEI38cR
	 7IxZxk+ZyhvejACu5zyF1SyeN9zkJGpuNWPIa05X/mFszByd2+JPjyfNQP3RjWcrP/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSqOPjvb;
	arc=none smtp.remote-ip=74.125.82.67
Received: from mail-dl1-f67.google.com (mail-dl1-f67.google.com [74.125.82.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45330606A32F
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 14:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45330606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSqOPjvb
Received: by mail-dl1-f67.google.com with SMTP id a92af1059eb24-18818daa3e7so573439c88.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 06:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914056; x=1797518856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nJChafmnsT+Uhes8RWicesFFjXS8HuqEG9ZU8n3ikDE=;
        b=CSqOPjvb+atMjAtbSBjAB3T0I08R54EPddutZViHYDoURyc6g870Dg7AZb9ECaGMNK
         X1jRhgAhqoODOr7HHufgChm1n0BpnGEpYzVYjnOAZCSntHzpw2ncLVzpmCwLKN1Pqzht
         LYOPf22hSSQMo1mjZ4E08Vp8XNv6dX/SB6vi7FvMqhW1oFvdd6RcMY+1Ngpk1rBDh+w+
         vPOGlSOo+GIa2IrDDXCUpm3W47dDPJRsSFZpX8fcJxU0aOcMxfxCsHR89GJnsi7jdG7X
         /A7qIKZZawF5p2DlvC6V4Qvp1ShPDXmaf1PXT322b79TjNg01z5RiDJSY82DO9/Dpayl
         ThBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914056; x=1797518856;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nJChafmnsT+Uhes8RWicesFFjXS8HuqEG9ZU8n3ikDE=;
        b=0p4jusuN2k+xjaNY+DrSYY0/N48X/RjWesldxppyjbKs7uDyRjySZ6LoGB2fdIt+pZ
         jeuc5GrTuKFKkbLK3KIr/zlCYNrhxgl0+ZrFimOLtbn7sKop6q+zL1xHqVINkDRCvLJN
         rgue9z8aZl8ALMmSxDoG2/gf545pqxJbw1CumyWxfuBdQ8+S2w9+80LvYHkI78OcDgGp
         R1ecjVoAdLE+z7gb9PdjbZZvsU3E5JEJirtyEGQFdSlwWPqLY4trN+QqCbzp7a61hHhd
         UdlwhIDpgQhblebTAnwD1kPKiI9yO4I2YQbAs4wBMK28xuvbkwqpvMe3dJOJS4DMztM7
         actg==
X-Forwarded-Encrypted: i=1; AL+hErERHxI2TZ73kIe82WHMfqtRzadr5LFfwltATku7+k0MAhFkcjQFtcDNfl7El6Fh8xepNFafiC635TH7+Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/zpYyVGeFSOaT5Fh2gN+ocLPCxtsd9LVzzKWC0yAfT5H9OlMVV
	kbptUP+adlotCLN1TtUOV2mkGU9I+w5WSxCYoz/5LbaLLQYIBY8aGiot
X-Gm-Gg: AZFdTZfKw+W3r1uE6gG+dmWD9X5Sut2N8SwKmskIP3lkXJeFN9tIWj/sMNNQR5kkS/k
	VIE6iKEk8x8ydL1oejFVS961INdgitOAn7FydDubug7nX2V6TIxIYgbjdqIKDlgfSnL6AOZr0PS
	A9bOzOKtaRsSNphpf8t53s2Oaqk/Dl9nTcg5g7KoFYzujfAUj2C17l+yvPLAdJcd8tTVUA+rn5j
	r6QBG0fjYt9EqHH/76coXYvT4diyh0MbP4VNIGraAh/8bFK5jBAxfeLxPV9N72nIFnqrWn8MDBN
	KkpWHgD85zZHFAniEsZZLGpzNJWsBs32jjkkDo8K7zw9YpbdNZ318IJt+oMe9ayA8NLI4jMkdME
	L+eR0hyB6q1EFvd+cTBdwqAs4N14kXbERZqKcfRQFgecoIOKnl3slih1SvB/69iRcFJp1xcr3Vo
	ti7XHsxqQ8sUQKzUE82JBGEJi/Z0MzLeAY63Q9cj/BRogKvh1l57OVLuo+qr4AtnOQ1mZWzgnaz
	iojjZ9MPmhmNKA9qpaJwLwU9hRetcM8plh9uur6TQyoEgiSyIoCE1oiml8q4Glynmi0t3ZScyWC
	cBFL5wG1nS5HSMwoLTb2G20T8A==
X-Received: by 2002:a05:7022:b14a:20b0:1b2:6d4d:9d8a with SMTP id a92af1059eb24-1b606df1d9dmr2397616c88.2.1796914056030;
        Thu, 10 Dec 2026 06:47:36 -0800 (PST)
Received: from MS-A2.. ([38.103.200.64])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ad149sm17863612c88.14.2026.12.10.06.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:47:35 -0800 (PST)
From: liruijian <li.richking@gmail.com>
To: akpm@linux-foundation.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] fixp-arith: Keep the 16-bit negative peak in range
Date: Thu, 10 Dec 2026 22:47:27 +0800
Message-ID: <20261210144727.1265192-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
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

At -90 degrees fixp_sin32() returns -0x7fffffff. Shifting this
right by 16 gives -32768, one below the documented lower bound for
fixp_sin16(). The cosine has the same problem at 180 degrees.

Ian Rogers reported that negating this cosine in ff-memless and
passing it to an s16 parameter reverses the force direction. His
patch widens the driver's multiply helper. Even with that change,
fixp_sin16() and fixp_cos16() still return -32768 at their negative
peaks, outside the range specified in <linux/fixp-arith.h>.

Limit the shifted sine to -32767 and use the same conversion for
cosine. This preserves the existing rounding at all other integer
angles. Cover both negative peaks, positive peaks, zeros and angles
beside the negative sine peak with KUnit.

OpenAI Codex helped develop the patch and tests, run the QEMU checks
and prepare this message. Claude assisted with code review.

Fixes: 559addc25b00 ("[media] fixp-arith: replace sin/cos table by a better precision one")
Link: https://lore.kernel.org/all/20261119170443.1513294-1-irogers@google.com/
Signed-off-by: liruijian <li.richking@gmail.com>
---
Tested on next-20261208 with GCC 13.3.0 and QEMU 8.2.2, x86_64 TCG.
The test-only kernel passed three cases and failed the negative-peak
case on both assertions. All four cases passed with the fix.

To run the suite from the patched tree with QEMU installed:

  ./tools/testing/kunit/kunit.py run --arch=x86_64 \
    --kconfig_add CONFIG_RUNTIME_TESTING_MENU=y \
    --kconfig_add CONFIG_FIXP_ARITH_KUNIT_TEST=y 'fixp-arith'

 include/linux/fixp-arith.h        |  9 ++++--
 lib/Kconfig.debug                 | 12 ++++++++
 lib/math/tests/Makefile           |  1 +
 lib/math/tests/fixp_arith_kunit.c | 46 +++++++++++++++++++++++++++++++
 4 files changed, 66 insertions(+), 2 deletions(-)
 create mode 100644 lib/math/tests/fixp_arith_kunit.c

diff --git a/include/linux/fixp-arith.h b/include/linux/fixp-arith.h
index 4d4f4a7d4749..c42087698192 100644
--- a/include/linux/fixp-arith.h
+++ b/include/linux/fixp-arith.h
@@ -4,6 +4,7 @@
 
 #include <linux/bug.h>
 #include <linux/math64.h>
+#include <linux/minmax.h>
 
 /*
  * Simplistic fixed-point arithmetics.
@@ -86,8 +87,12 @@ static inline s32 fixp_sin32(int degrees)
  * The returned value ranges from -0x7fff to 0x7fff
  */
 
-#define fixp_sin16(v) (fixp_sin32(v) >> 16)
-#define fixp_cos16(v) (fixp_cos32(v) >> 16)
+static inline s32 fixp_sin16(int degrees)
+{
+	return max(fixp_sin32(degrees) >> 16, -0x7fff);
+}
+
+#define fixp_cos16(v) fixp_sin16((v) + 90)
 
 /**
  * fixp_sin32_rad() - calculates the sin of an angle in radians
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 5db38ce48e83..da1f18cbe9d4 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -3616,6 +3616,18 @@ config INT_LOG_KUNIT_TEST
 
           If unsure, say N
 
+config FIXP_ARITH_KUNIT_TEST
+	tristate "Fixed-point trigonometry test" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	default KUNIT_ALL_TESTS
+	help
+	  Build the KUnit tests for the 16-bit fixed-point sine and
+	  cosine helpers in <linux/fixp-arith.h>. The tests check the
+	  zero crossings and the documented limits at the positive and
+	  negative peaks. They can run without any input device.
+
+	  If unsure, say N.
+
 config GCD_KUNIT_TEST
 	tristate "Greatest common divisor test" if !KUNIT_ALL_TESTS
 	depends on KUNIT
diff --git a/lib/math/tests/Makefile b/lib/math/tests/Makefile
index 85e1ad59f29d..7c6bcd7c0ec0 100644
--- a/lib/math/tests/Makefile
+++ b/lib/math/tests/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
+obj-$(CONFIG_FIXP_ARITH_KUNIT_TEST)	+= fixp_arith_kunit.o
 obj-$(CONFIG_GCD_KUNIT_TEST)		+= gcd_kunit.o
 obj-$(CONFIG_INT_LOG_KUNIT_TEST)	+= int_log_kunit.o
 obj-$(CONFIG_INT_POW_KUNIT_TEST)	+= int_pow_kunit.o
diff --git a/lib/math/tests/fixp_arith_kunit.c b/lib/math/tests/fixp_arith_kunit.c
new file mode 100644
index 000000000000..1e5f13e08763
--- /dev/null
+++ b/lib/math/tests/fixp_arith_kunit.c
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <kunit/test.h>
+#include <linux/fixp-arith.h>
+
+static void fixp_negative_peak_test(struct kunit *test)
+{
+	KUNIT_EXPECT_EQ(test, fixp_sin16(-90), -32767);
+	KUNIT_EXPECT_EQ(test, fixp_cos16(180), -32767);
+}
+
+static void fixp_positive_peak_test(struct kunit *test)
+{
+	KUNIT_EXPECT_EQ(test, fixp_sin16(90), 32767);
+	KUNIT_EXPECT_EQ(test, fixp_cos16(0), 32767);
+}
+
+static void fixp_zero_test(struct kunit *test)
+{
+	KUNIT_EXPECT_EQ(test, fixp_sin16(180), 0);
+	KUNIT_EXPECT_EQ(test, fixp_cos16(90), 0);
+}
+
+static void fixp_near_peak_test(struct kunit *test)
+{
+	KUNIT_EXPECT_GT(test, fixp_sin16(-91), -32767);
+	KUNIT_EXPECT_GT(test, fixp_sin16(-89), -32767);
+}
+
+static struct kunit_case fixp_arith_cases[] = {
+	KUNIT_CASE(fixp_negative_peak_test),
+	KUNIT_CASE(fixp_positive_peak_test),
+	KUNIT_CASE(fixp_zero_test),
+	KUNIT_CASE(fixp_near_peak_test),
+	{}
+};
+
+static struct kunit_suite fixp_arith_suite = {
+	.name = "fixp-arith",
+	.test_cases = fixp_arith_cases,
+};
+
+kunit_test_suite(fixp_arith_suite);
+
+MODULE_DESCRIPTION("Tests for fixed-point trigonometry");
+MODULE_LICENSE("GPL");
