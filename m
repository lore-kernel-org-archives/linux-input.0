Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349975;
	b=pEe//q/j9STjnpTk515rFRXhOtgix3KC8nOhrLK0XDYgso3IZi1Y3BF/gkVODrJxc1XX
	 1iiQefHuTqDe3+39Pr9l63oQ3tlKpoPA30DTEtKxPyeBnSPYXA6Y/aF3jkC+q9beAu69X
	 Tr9cf61MbPQS6IXkw8aFDM+bYkIs2DBU0a6TvoW28+wI++0oWmOaIQ6MWvwhy87SmzoBo
	 HaS3MzayfTwGo6F6sWN0v9CpiSvRG5OyjOTJqM1a1Q+it34xjeLYgvmT/P0NuOyuiQTBz
	 xFoiSalGRwPDiG17bue8UgpL3QOhkdZ6YdgLpqhNof5fNtNb5p3QmeK3fMxQon5upDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349975;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=LXBLmoH9H2rHU/QFPRql7Yh3BwP63LXeEtRY206C9Js=;
	b=gS8H36MnnAyQS12XCoyvoQ3TEZzUmRYiT+wEQVVdkftqkfmt00gW1N2RFmlVMa5eR3RS
	 2tvTrao78eHgb8R45xg2XL1pN028Mfp8Z5wtMybObiod3iIA7oma1r4AGax1k3ObBAcqP
	 yCdep3XXrDuI9RcxIam2bmgKMuMgUQX4XcfbyAcYnChTPp/qBhi1xW+vAri8I/ZyhLZs5
	 CVZey73NXXada7g2Oqgg3Q/Yobo6zXOy7tagsRibk0hqTU/hRN59xVB+cchFkWp+DjZ5E
	 H98ZB/Jr7Zz62BRnxYMpxkUPz4BtEC8PErT2lCUscY+b+flheF0nlSkNJ5N4A67uu5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=o0W87zVx;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91804606A322
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 02:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91804606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=o0W87zVx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=LX
	BLmoH9H2rHU/QFPRql7Yh3BwP63LXeEtRY206C9Js=; b=o0W87zVxNkdi4R7iqB
	mhV/6FY0dvDu34W/xY8WO3ETTGll1B084IANYlANnQ4xmvpNKXogMw9bB+fUc0Sp
	FZQkt2lG0zR4AyZSDucwsxjWwtkG0CFKqn2SW/XdrVzMWFEOF4vlpcm4e+yhpAmE
	OUDL470R64m7zw5PoOcwCRvEc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3fyQIIBJrg8DpMA--.45812S2;
	Fri, 04 Dec 2026 10:06:01 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] HID: use IS_REACHABLE(CONFIG_HID_KUNIT_TEST) for inlined KUnit tests
Date: Fri,  4 Dec 2026 10:05:58 +0800
Message-ID: <179634995880.74470.16564934617135542670@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3fyQIIBJrg8DpMA--.45812S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAFykGFy3Zw47Jr4kCF1xZrb_yoW5Aw1rpF
	Z5JFW2yrs8G3W0kayjvay5Wa45A3WkJFyF9FykC3yDZF1rAa4kGF90ya4DXry5JayDAana
	gr95tr1fWF90v37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUjApbUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7glpMmsSIAk18wAA3q

The HID input and UC-Logic KUnit sources are included by their
respective drivers. With HID, UC-Logic and the test option modular, the
ordinary ifdefs omit the embedded suites from those modules.

Select the includes using IS_REACHABLE. This changes inclusion in the
existing hosts; it does not introduce a separate test module for a
built-in host.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: a64cbf3ce631 ("HID: uclogic: Refactor UGEE v2 string descriptor parsing")
Fixes: a251d6576d2a ("HID: uclogic: Handle wireless device reconnection")
Fixes: a608dc1c0639 ("HID: input: map battery system charging")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built hid-input.o, hid-uclogic-core.o, hid-uclogic-params.o on x86-64
with GCC 11.4 and W=1 (CONFIG_HID=m, CONFIG_HID_UCLOGIC=m,
CONFIG_HID_KUNIT_TEST=m, CONFIG_KUNIT=m). With the same configuration
the 3 affected suite symbols were absent before the change and present
afterwards. The suites were not run.

 drivers/hid/hid-input.c          | 2 +-
 drivers/hid/hid-uclogic-core.c   | 2 +-
 drivers/hid/hid-uclogic-params.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
index a4d3536c7af29ad8613be998ba31788992090ca2..c97490fa3f8c9b5142a6e402f9c807f80d245289 100644
--- a/drivers/hid/hid-input.c
+++ b/drivers/hid/hid-input.c
@@ -2478,6 +2478,6 @@ void hidinput_reset_resume(struct hid_device *hid)
 }
 EXPORT_SYMBOL_GPL(hidinput_reset_resume);
 
-#ifdef CONFIG_HID_KUNIT_TEST
+#if IS_REACHABLE(CONFIG_HID_KUNIT_TEST)
 #include "hid-input-test.c"
 #endif
diff --git a/drivers/hid/hid-uclogic-core.c b/drivers/hid/hid-uclogic-core.c
index eea4238b9421384b2eb4cb455b79a9ab3076efbb..821cc4a72d84809dd258b22d88fa5db966a4369a 100644
--- a/drivers/hid/hid-uclogic-core.c
+++ b/drivers/hid/hid-uclogic-core.c
@@ -657,6 +657,6 @@ MODULE_DESCRIPTION("HID driver for UC-Logic devices not fully compliant with HID
 MODULE_LICENSE("GPL");
 MODULE_DESCRIPTION("HID driver for UC-Logic devices not fully compliant with HID standard");
 
-#ifdef CONFIG_HID_KUNIT_TEST
+#if IS_REACHABLE(CONFIG_HID_KUNIT_TEST)
 #include "hid-uclogic-core-test.c"
 #endif
diff --git a/drivers/hid/hid-uclogic-params.c b/drivers/hid/hid-uclogic-params.c
index ed16f50f21edc8f7fc16f1144eee21253247d402..8c5617bca7a17ec5255faaf5869f697135d3736f 100644
--- a/drivers/hid/hid-uclogic-params.c
+++ b/drivers/hid/hid-uclogic-params.c
@@ -2019,6 +2019,6 @@ cleanup:
 	return rc;
 }
 
-#ifdef CONFIG_HID_KUNIT_TEST
+#if IS_REACHABLE(CONFIG_HID_KUNIT_TEST)
 #include "hid-uclogic-params-test.c"
 #endif

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

