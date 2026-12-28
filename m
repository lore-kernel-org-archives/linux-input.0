Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798426238;
	b=H3QvNuFUMglswQ763nYCzGxro5niI11SlfMQYYPt3F3ve5mwoWS6WA9BLfOxIDFyd6ud
	 YOQvr4eQo/eobFBVPrfH2L+2G43nXwuwz2ypN4dztFWFUWO7Fbx1H7hg6BMu3CE6DBv8+
	 m8rzgYej1otM640MYYIOdnZ48sF5rGu+rFbQ1oRt/1NeLkdsg4+KEbj7CREv0PcKj+fIN
	 6DhJ3pgXRZ0fgeA0mZdpvfKm92A2EOZfLJH6vxPGV7TBB0y7IEeLPYnXLgnRF2+/uj8tY
	 6HIAbzHuQt7BcqAibgE0QZofpN1WhQLZBHjWAoHlhedQeepEDlyXLu01vgusZP5s+aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=nLjGKrQLhL+dQk+7vdQKRgYxm6Ul2WTJAodf35vPMgM=;
	b=h2/KtIuF3K1TmiMDvSD5ZICOupkv19ITNwYhIO715lmIIgS3My6c64rR+OWFm45lzT+8
	 gYMC2bh608vw5/S07QBQBjsm0dcZAOpoPUyIAsmUnqFVOi1J7k/UCOEcs690r49IlDH/X
	 BtEjaGx06A3YqTa8Mc41PyEJbpaOYt3k44nm8+IJzDpsHZKEOVk1mQtVgg4Hr0GS080FR
	 2qeYVQsV8nRl2B/qZrn8Mjeua3GR23ksSfwx5Dp+5T+U2fWAZOqEUHYjUVs9JYNu7pdfo
	 PKfsFxwF8f2FKnFh3nDejYSCOtsfWu55Py/g0z+0edcswhCOgCz+coajHPUD7jGKzew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yE3QrSUE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D33A606A689
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 02:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D33A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yE3QrSUE
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-68253fd6136so547810d50.1
        for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 18:50:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798426237; cv=none;
        d=google.com; s=arc-20260327;
        b=fBqYttuHMiHGyiKH09Cv0LDd1VKl8X6s2i8AMSz9DgPccaitnMdk4aGVqzIthM0xBE
         i5ohg6kbrAZvx9BJJSu5HVVRShb+HM/j6Vr742mQ9sFVVBdiphZPIw1CXSHhNMJEJzW1
         ifvSP8jeT51uwyTPeeCtgK/NXCysfrWvRJKUVDcSeH4/EI3mLN05TahluvPCNvG0dSut
         9Ba/iDT4nsslds5s5lOI6SysUqKv3iOpCoD0wpTu3W4ifc6A97olakudm9600tgpDEzp
         HhF+u4mhhNSEGzsXoRGMBT9Kgvy4v1b8UUY83EM2ahh6LX4yaGEnHBV6i4kLzoHg2Lbl
         skzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=nLjGKrQLhL+dQk+7vdQKRgYxm6Ul2WTJAodf35vPMgM=;
        fh=aU9qPfDfLJEZlDqh1q6n6WY/02+PfIDt4/JLaGomBu8=;
        b=PtY/yBAJzvCkKKE80iHolz75/goBQN1zQcPCe4wTsTnIdoSkl5N5lwLM0vhaWp4amr
         4WJxfie8SieusQPMojWwrdexLyoxd4YWstzT9kAhl185fE98xWeUgJUq8MenpqJ1QvCg
         Ht0hwFb/Y7xPA494Qlzac1fdRE3PBFr95Z2pg0xDdUvRKXgJ1qjbnioD0CSMhta0UxiM
         b35EVGD2ter3WnK5Bxcb93i3LCi/xMhweFlpc5w6RUeFrWK62QWqeJhZF8krmwjc88et
         Bl11Hnw31vYngma7pXXj9MaBLiT+aWXAXM0xMxvsAoWx5BSx/IMTvM3UKWJ5Dfyb9fDM
         f/SA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798426237; x=1799031037; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nLjGKrQLhL+dQk+7vdQKRgYxm6Ul2WTJAodf35vPMgM=;
        b=yE3QrSUEsSoWl0uqNxZM80NQheAj/PIXlKgWUDxEf4/Wih0ck4uvT7GRc4IZJWvEvg
         ucfK1x+DXsYeome313Sjua1r/+gQhEx+JQZd4OOBmRDuHO9LhGTDNAtIkv2VE9hz5Jd5
         juOCLApZUsi1U45bF2ibdYKWDSj8yNmDTLXTRT+KuwnRLdyNU4ES71yQlNP8Uc6n5kPY
         pSbThAl+NYmZ9gJHVrZwnE+Vxsue2KpKwdMs40N8GPWV3o/5s2QgWL7KzMmP6D3xm2QH
         Ont1ip9a0xnKxELwYow3omtxH1pT8FLgGI1K/4JGHtWWHqRLNJXAZp3BDoCChehgriXg
         Da9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426237; x=1799031037;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nLjGKrQLhL+dQk+7vdQKRgYxm6Ul2WTJAodf35vPMgM=;
        b=OqmkYnOqj2+IauH2gg22G+P4bmTRkNuIm/jIVvVZSI4oSH+hGWIaSIOoiySHVj1YYX
         2oW3VsO9LqcLeg0SZWpnzCJBs4Uw/j3CWxZ2Q+HqzOnOjWY3yyTtVzBTm8EpwfCeSTtk
         uoDybq8Vdjf58lHDSH+/csJ7ITJBqoujV7dmZWF1jMFTksCUYVSP6zk4AXV6MU17lQ/O
         CVtgrrp4rAu3fn7zbwSCl6MpRdGdH4U22PJO2wXCdZhkZoEZYI/Wd2cKGac8IRMbZRu+
         BNRvmoO9l5dgrebqTA2duHWMssMtRAi5yMUeZeefDLW6HgJbT7o5gTGRMjucphkjTbAC
         g3AQ==
X-Gm-Message-State: AB4q+uGFj+SfsgW4Mnjwt7Fm/1a2RtgBdeng98IEni3hzqV0pJx/Tew+
	VPwRuCNnEuq58hcShjXC/3wb9rS7Tv0uLZ6Tni3B5imEvISPlxks919QEdS4OfxlnouBCImFaWR
	yyNNCkm2nk3H9J9WdSE6btcT141wW/fo=
X-Gm-Gg: AZFdTZesR2/kPgFLwLrDR07Ep97udApqw9BcONfXtdkFRhtrOTqsHmmMs8Fyp5G9quk
	wr+vntRq5eOWPBio+rFK91OdsV8zt0mGW9Sr5Vhs+hTajbO/B8+T4IUeeEgYUgT/F/sGNX5GhyE
	8NYYdsBd7HPrSsOVdv/RP6WeaVWEECM5oy+oMWE3xejBEU/p4tGZ8K94/uSN2YeicnJYiRKHGUc
	nmi/S5sZ7zcfknClZsbf5O13sTPjkmbaNI5vKfBCY/l3DXUQ9ADmXIT8baNHAiGjnb9/Z4C2oTQ
	i49IVKH6oAjcpO26I/ptDV41GP01usdXkYmhxIbYixu974CMtXaHVKsJ/mEH3Cov6dXpkZK6Uxn
	Cn4devHgLF5pKpN6oZdugVv+KWiQEBPOyl2eFr0VQ/M6akWRXMlCGqOlmUXY=
X-Received: by 2002:a05:690e:b86:b0:67d:e9c9:8dea with SMTP id
 956f58d0204a3-6820eb59c9emr4435317d50.66.1798426237557; Sun, 27 Dec 2026
 18:50:37 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?6ZmI6ZyH5aWl?= <huocaijiasuo@gmail.com>
Date: Mon, 28 Dec 2026 10:50:26 +0800
X-Gm-Features: Aa3M54ro2eOtKUwW9mUjy2JSXbCpOUjvVADVfE0EF9r7yfP2xVKwBsnglJEnGr4
Message-ID: <CABY3jGbvXqeHiEHMbWnp=qriYuY8iHu0p47Zv4H9=npa9zOJFA@mail.gmail.com>
Subject: [PATCH v2] Input: hideep - fix sysfs attribute permissions
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The version and product_id sysfs attributes only provide a show
callback, but they are declared with mode 0664, so they appear
writable even though there is no store callback behind them.
Declare them with mode 0444 to match their read-only nature.

The update_fw attribute only provides a store callback, but it is
also declared with mode 0664. Declare it with mode 0200 so that it
is write-only for the owner and not group-writable.

Signed-off-by: Zhenao Chen <huocaijiasuo@gmail.com>
---
Changes in v2:
- Also change update_fw from 0664 to 0200, as suggested by Dmitry.
- Resend in plain text; v1 was line-wrapped and did not reach
  linux-input@vger.kernel.org.

 drivers/input/touchscreen/hideep.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/input/touchscreen/hideep.c
b/drivers/input/touchscreen/hideep.c
index 9384657..7a7f64e 100644
--- a/drivers/input/touchscreen/hideep.c
+++ b/drivers/input/touchscreen/hideep.c
@@ -934,9 +934,9 @@ static ssize_t hideep_product_id_show(struct device *dev,
  return sysfs_emit(buf, "%04x\n", be16_to_cpu(ts->dwz_info.product_id));
 }

-static DEVICE_ATTR(version, 0664, hideep_fw_version_show, NULL);
-static DEVICE_ATTR(product_id, 0664, hideep_product_id_show, NULL);
-static DEVICE_ATTR(update_fw, 0664, NULL, hideep_update_fw);
+static DEVICE_ATTR(version, 0444, hideep_fw_version_show, NULL);
+static DEVICE_ATTR(product_id, 0444, hideep_product_id_show, NULL);
+static DEVICE_ATTR(update_fw, 0200, NULL, hideep_update_fw);

 static struct attribute *hideep_ts_attrs[] = {
  &dev_attr_version.attr,
-- 
2.43.0
