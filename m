Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690392;
	b=Y2gUuXQ9/ylTlEXyEH9LdzQUhBs3inZ6ioyux885ARUBqK6eq1WdL+iQ48s8lmahe7aj
	 0jsiHq4RFMjVGxUCtl97XaLdiqzOjgzQfZy2pBYWIvFvLVfrQCJLIRQisoXl+g+XWkV3v
	 ckuLA+tmU4OerwgxPV0XGk8ONIv8OHbXp4SNQecyiMd5MYyj5DIsE7voOcICWlXBAj9e7
	 WpdaHG2jiTD4p4dpZMNzdfBWX7Ou34pMrKGODMTfRLkzVhd8axHZhWAX+0yyv/yF5nUdI
	 KWmRAzZHd63Y47wuB4ytEjosKJjpwrBlBs6AUFCy8lv46rjpibRGur86Zuuieh3QWJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690392;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=66y8UsjRlcJvszViiPrlB+NT+fA/JACsK0zKSIp9zHU=;
	b=LXDAycIOKy2MUHLlZ0LO3sYTyykByTNhRVJlijLqlnSHC2oKrzquNgzcYNRa4knsZ7aP
	 EvdYXwJMorPfUhWDHIfXSvnklXtlD/o9V4Px4WQ+N9KxHIOesDi041iY6zWmJRa2No54N
	 Hw9tlpYk04qyrMT24+x+a7Ug797ddWlDTrx9JmGRMkKaLCxSwL9hmbRS8ksV4cbaRo352
	 5rQ6ukv1UXGcp3UmDgtlfoJJUEQBbXeOcLb/sqsv//reeCgey2kzXPeSk2T/82+eIfNp3
	 F37OspgzjuXK0SaMkwsqOeYvWOcLOxBYeeHFoRyjhq7EuJX7xpqOZAu/iSH06fROUIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=wKmNNzfb;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 240FF606A6B5;
	Tue,  8 Dec 2026 00:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240FF606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=wKmNNzfb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=66y8UsjRlcJvszViiPrlB+NT+fA/JACsK0
	zKSIp9zHU=; b=wKmNNzfbX51oMRd/g6aDHhy/SzzKI0cxH4mo1jeSbgsajCiBii
	1wlBo3KyHXZiHQPp5K/PBpkaBHaHKA4SwnxvWitsXtP2jePKj8gRP1dTkIZ1KTWP
	qmx7Y5iXi1S4+JJ0CMPAmUYNG/1NDpThIXPEHGICKoULX50JX7fckFQsA=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgB39DjKURdrAco6AQ--.1643S3;
	Tue, 08 Dec 2026 08:39:39 +0800 (CST)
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
Subject: [PATCH v5 1/6] Input: aw86927 - fix the 7 V boost reference for AW86938
Date: Tue,  8 Dec 2026 08:39:33 +0800
Message-ID: <20261208003938.641444-2-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgB39DjKURdrAco6AQ--.1643S3
X-Coremail-Antispam: 1UD129KBjvdXoW7Jr15Zr1DGrW3ur1ftF1fZwb_yoWkWFb_C3
	48Zwn7Z340kF1kKa1DtwsIvrZIqrn5Wa45X3Zavr15KFyIyFsrJa18Xr4UXwn7ArWDA3Wj
	yr4UAasa9a4FgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbh8YjsxI4VW3JwAYFVCjjxCrM7AC8VAFwI0_Xr0_Wr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r18M28IrcIa0xkI8VCY1x0267AKxVWUCVW8JwA2ocxC64kIII0Yj41l84x0c7CE
	w4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6x
	kF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_Cr1j6rxdM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82
	IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC2
	0s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMI
	IF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF
	0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87
	Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU4YLvDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREOB2sV8CO1HgA5sm

AW86938_PLAYCFG1_BST_7000MV names 7 V, but the register encodes the boost
voltage as ((mV - 6000) / 2 * 0x8313) >> 22 + 5, so the value used since
AW86938 support was added, 0x11, selects 9 V.  Program 0x09 for 7 V, the
value the vendor driver uses for these actuators.

Found while adding the AW86937 variant, which shares the register layout
and the same wrong value.

Fixes: df53055c540f ("Input: aw86927 - add support for Awinic AW86938")
Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 drivers/input/misc/aw86927.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/input/misc/aw86927.c b/drivers/input/misc/aw86927.c
index f53b8f004..02cf7ea74 100644
--- a/drivers/input/misc/aw86927.c
+++ b/drivers/input/misc/aw86927.c
@@ -47,7 +47,7 @@
 #define AW86938_PLAYCFG1_BST_MODE_MASK		GENMASK(5, 5)
 #define AW86938_PLAYCFG1_BST_MODE_BYPASS	0
 #define AW86938_PLAYCFG1_BST_VOUT_VREFSET_MASK	GENMASK(4, 0)
-#define AW86938_PLAYCFG1_BST_7000MV		0x11
+#define AW86938_PLAYCFG1_BST_7000MV		0x09
 
 #define AW86927_PLAYCFG2_REG			0x07
 
-- 
2.53.0

