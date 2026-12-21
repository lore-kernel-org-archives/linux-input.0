Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832121;
	b=AJAQUGM40ieT6VC0oJ6q2RIVLX7nQZbkg8LxNpxNYanct18YVk4hMoDsA0gYFXaav4Is
	 OhtqLT1yua1cFWXpCw0duzrSDqfHtQnomXKE5eaP7/qZtx3TCF+slEHr9yHmnOQgWWpxV
	 cCW0H6cXhnJbLeARflPO0/jao+IGOvAylxBBl94Wra0oSKoCLLlJMfuF9QwcEcC1dSuLD
	 Exfl4HX9NOGdilE/9iN+hQ27pTWr8TteL3JdeNEIkmSwXu7FmmjHqjwGo2fWlWVpvsfmu
	 tRml9TpRr0IWH8oo5MgZX8p0HFIGzuIMBjvpXlT7xV1OOqRCe3nRONclEhkAEBVcHlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=gRXSx5tWfGJSrGS+6QuCFpS435yL9rCnRlCrqjl5dzU=;
	b=gD8zCHQuxg/VxnUK+lL3cqFDXb0wN2/apUG+ddQzN+me2F8NcvOkkhRSeCeJGMYrvY6y
	 W+K3Nhq2VBDBo++ACt3hYNl4yeuRlOHdgUnfrh4Gvf/rGa1EIFkPYQQ1ae28Uf8yUDwtc
	 c3Dmgl1z90CstqfAJRx8d1LBMB4W3Pgf8j4XnyOSyjdevDrH4rI9kbGA8urn5P9qveym/
	 4HvEK4MjCMvVIH0LI28FlU82Lr5aQsLJWgeY/EabpE9mfHKxJppy+ByrXSgRRFVKyK3WS
	 /G1sbI5jrHt9pXZGILw2tN0GH3MBIDGLWVY+kAclvduZhKWHZx9DdqYSpIAsDL5Tt+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPKJwK5b;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BAB93606A333
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 05:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB93606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPKJwK5b
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso1883856eec.1
        for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 21:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832120; x=1798436920; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gRXSx5tWfGJSrGS+6QuCFpS435yL9rCnRlCrqjl5dzU=;
        b=SPKJwK5bZRgZLchfhkhGNZlrb7Ecr0xsrhZqulBKTo0ENjWK1G8Plsci/4kbahDtV1
         gFhf32VOZfOq11gWR1hxUeDg1wTIk1eV4VcPVju1qMF1zIv1tJb57aI02xBfwVl5IN7l
         4BwMfHs5AH9+CiHJ9p/4pFiJCs8QVPIzAhhdyJXXlm7jyXH+UUu95M3LeT8uyfoyAs3w
         PDerCgYWhZ2iookcknfsdre7rpKNOOXY9vDxRXYwBWfd9vY4bald9o96IGGoYu9mTgAJ
         S4KNy7xQaIXGP8cg7AbUadL3ivGJFjBkFc84siFlWnB/JyVqhxj+YHrc6P+Co9WFOz1u
         SCSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832120; x=1798436920;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gRXSx5tWfGJSrGS+6QuCFpS435yL9rCnRlCrqjl5dzU=;
        b=mpGBAvS6X4WLSNliZfu0mNF6OM6wixhsCGrG29W//da4bhRiLe2S9enoW/4OCSUJaw
         oYumyPsag9HcM72/OlVP8Wpiuv9+5hoGFgUpLZ9nArEwcJkD+YF4J9NUZmTE0fLZWvGC
         F4Qi4ElHinIGUfaneTAmdHfnWyjYN7kppgY7fIk8buFEEoE7ZAduYW8Jshr9RSqDwead
         RL+RnSqYAX+7K2Kffyw7dAn/1/PHedV6uBaDixmKUpFAJd0roQQdmjdNNq7x1TBO93Yq
         RTVafI7DEs9MFUvMVCixceQ6+aMJFoxSdksKWJp2BbKzVfGM8YOML+uaVPR4eTRYwZE5
         4Qsg==
X-Forwarded-Encrypted: i=1; AL+hErFnn6pyYh+OCApk30qCmrWpodeEmcimD+DV0qQbB6DSjOxLAYvijScQSkqLlfYB6+iq9PZwCg3gIveQWA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzut1KseYi7Yk2MMJMMgxme5pRi3YzKiLj+puVzc8ERWCkKgBV
	gTY1dQ3rGKGot5WFPfUcWDJ07m1weDGpxBWj1jgkicq45aKbP2f9ipgv
X-Gm-Gg: AZFdTZedu/4W7MUvnrMMqCxoryJOEq0TYl+npS74QRRD8PNENoFuNyMluC2sDH/lK1C
	WQJRllvmRWT6Igq6cK/X6tH3cwJ/cR6NIIfrHl4CZKp12poNLlwQFu7NUpQw6vHOiuUTn2RO4kW
	JUmKaavZf+ltEBLXfUBpKXjmGCabP7LkQASFS0doNZzI8B4RTnxhtB9OQ2H+vP+zEqtojzDyliW
	avA4MwekD3s5AVS6aeFowam5TmXe7gl1QX9+wFo61x+odxQRq/7N+HoBFTGp5PavhIsLVTgOjnV
	G2phJM/iFmbkEJjbteLs83bvh7NWfKqIqOThW8EseDmvLrZifWODRx7FAJCji4psklqbJgL4rfm
	5Kwhn0GjdeI58AbgGl8hpOoke70bH0Dhw5NqeBT6Mwcp7O94F43iH7qLgcaL+dmVLCr4yJruf/1
	sAsw6jds+h2RMBh/8JSUf6cT9m4xpySIpVj8QeMmeNwMxgAAoviRssW+RNP0qYjANlLytkhi/Ss
	fFPVnH5OhpPkJE8X9mfWEjCorBu+PYuZPqVVU+8PMJuNpH0AYRtbSgl7ZyjetI1mX3GsL7bsIkg
	rBcm23N3BDc2PNaLkDjA6M8G2+zPZDxqUSFzWDJR3w9hdRXS522XQCpwIR8CfUAspuMLm7JnDoC
	cWL3GaarIO8jBKFU=
X-Received: by 2002:a05:7301:2f8a:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38a9a024e3amr8808670eec.2.1797832119724;
        Sun, 20 Dec 2026 21:48:39 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm20988207eec.16.2026.12.20.21.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:48:39 -0800 (PST)
Date: Sun, 20 Dec 2026 21:48:38 -0800
Message-ID: <728ed94266ddb69bcfaca30d9fe23678@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: naor livne <naorlivne@gmail.com>
Cc: lovekeshsolanki00@gmail.com,
	István Bosznai <istvan@bosznai.hu>,
	linux-input@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] Input: synaptics - ThinkPad T490 (LEN205b, TM3471-010) misses short taps over RMI4/SMBus
In-Reply-To: <CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com>
References: <CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline

Hi Naor,

On Sun, Dec 20, 2026 at 08:56:54PM +0200, naor livne wrote:
> I have not tested that change on the T490, and I have not read the F01
> doze registers on this pad, so this is a lead and not a confirmed cause.
> Some TM3471-020 pads are reported there to work at the default settings,
> so T490s with a different pad may not be affected.
>
> Would setting doze_interval for LEN205b be acceptable? If not, could
> LEN205b be dropped from smbus_pnp_ids until this is resolved?

We have similar reports of dropped short taps on other TM3471 ThinkPads
such as LEN2068 (István, CCed) and LEN2072, so if the F01 doze settings
are the culprit I'd rather understand what the firmware defaults are and
fix it properly instead of just dropping LEN205b.

Could you and István please give the patch below a spin, send the "F01
defaults:" line from dmesg, and check whether rmi_core.doze_interval=6
fixes the missed taps?

Thanks.

diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -7,9 +7,13 @@
 #include <linux/kernel.h>
+#include <linux/moduleparam.h>
 #include <linux/rmi.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
 #include <linux/of.h>
 #include <linux/unaligned.h>
 #include "rmi_driver.h"
 
+static u8 doze_interval;
+module_param(doze_interval, byte, 0644);
+
 #define RMI_PRODUCT_ID_LENGTH    10
@@ -552,6 +556,28 @@ static int rmi_f01_probe(struct rmi_function *fn)
 		}
 	}
 
+	dev_info(&fn->dev,
+		 "F01 defaults: ctrl0=%#04x adj_doze=%d adj_holdoff=%d doze_interval=%u wakeup_threshold=%u doze_holdoff=%u\n",
+		 f01->device_control.ctrl0,
+		 f01->properties.has_adjustable_doze,
+		 f01->properties.has_adjustable_doze_holdoff,
+		 f01->device_control.doze_interval,
+		 f01->device_control.wakeup_threshold,
+		 f01->device_control.doze_holdoff);
+
+	if (doze_interval && f01->properties.has_adjustable_doze) {
+		f01->device_control.doze_interval = doze_interval;
+		error = rmi_write(rmi_dev, f01->doze_interval_addr,
+				  f01->device_control.doze_interval);
+		if (error)
+			dev_err(&fn->dev,
+				"Failed to override F01 doze interval: %d\n",
+				error);
+		else
+			dev_info(&fn->dev, "Overrode F01 doze_interval=%u\n",
+				 f01->device_control.doze_interval);
+	}
+
 	error = rmi_read(rmi_dev, fn->fd.data_base_addr, &device_status);
 	if (error < 0) {
 		dev_err(&fn->dev,

-- 
Dmitry
