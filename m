Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161506;
	b=fEknrsn/TcCxLiC8cdhE1gVwPE9grUfre9ASzOO75kk2sIcrsQkeJZHx7GzCsVCRFvpv
	 wWngC72Pl6bMYHQx0xd4X3eiWAKkN2xbV2qxccf89H47br1UXkAAei0YtXox46uMRuCnO
	 gLRl0G6uCD1ZLk2XN/JXZOkLTaqsmhZh/FPD3gLghgWjW/gh/vCpWEkWQCzyXzyQtb3x9
	 lzj7OEFZG1OvThFpn4oLSOIyqa1c6rl7HvR9DqaLDyJ4du0Ywgw1NmyCpwc/OYINpOzgy
	 Ey5WW3WqBItzo8bOfMZvWr2GKDeXIUXB1f6xRr+Yq/4L3qWAgJF1Ku0P9eOtN3N0SdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=5vkZ2d7fzy4vceB18Sip9NxOBVAib7OTihCE7zFn/t4=;
	b=xR/YVvRn/dyBVpGWpEzYHLOyzDI4Akn7LAmiF/ebsm4TK353UKJ5gfuZBu4En2WtsCr6
	 qG4FDmf2f5MqlXZfHCbg0paVmr59lSqF/LOWwlvHoIux99yErj+YJWilfOEh4mA5uK6R3
	 QcWxtKUFNUkknWbM3KCu/2HiIIRaRSNDzzEGDynwpUY5M3QgpWlG6ILwxAeiOzecgV9fH
	 HGUpg+7GLuN9X/j1O2QBMp73C9dFJLeqB9bWU4hi6Jftw4sWRpXw4LYMY4jmYxlS8F9Zh
	 SJcCT2pkpggQoDtRYtZvZGE9M9ay5kriFpmf+qj+cxqGmBFfWt6bQ5LL0fhj4fpsmXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKSkyAKS;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C7E0F606A31F
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 01:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKSkyAKS
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2761c69fbso5899540c88.0
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 17:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161505; x=1798766305; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5vkZ2d7fzy4vceB18Sip9NxOBVAib7OTihCE7zFn/t4=;
        b=mKSkyAKSaLHA7xmWQm1ousIg7YrYeCe0cpamQsA8d5LlxiZ8LrBo7V1GPXp6TQ34v3
         gmzE8nr06DRpjIhihws8QNHuojjkoavnN6LzQtjHCR+cZ+0nzRCqec/kiW7wyHLHXJac
         gSA0twU6vawCH6epGVXaJ6jnd3Oqzw4GJZhVwIdmxfjxdFo9cLoBtQrOvWXkhERsCMi6
         dO0/jPGXQ1ON/jWD4OoZ5qIoLVOD7xv4/pUou+Qpz4Q7ZLHNABupLc5tJ49GPq1sE1e0
         3kG0AdaJvglLlTumz4qYMqTDDEq/p4OnTXZJFnwDx0u0iSaUER+8b0BaCOQZYj/W7/GL
         wjmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161505; x=1798766305;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5vkZ2d7fzy4vceB18Sip9NxOBVAib7OTihCE7zFn/t4=;
        b=RkY/WR/xa6+CsIhk0D3oDIWgvGLEvhp262ypv2D0AlTAJIen5UnbR8EBhk5rKA8fW7
         mQWqGOGj22HBn7w9ENGR7RD1BA1JoGd8FYTK2tqCqOWa16FvpGyE24HvM9dRU34+pUBj
         RlqU1kITn0Xl8vl8pnGja88G+EbwapbreBv9EKu/8x3UOaDruXmbUEoZ40kw4EHtgphN
         Yx1r0mmgR3Y1NlcLxQdzoRg+PYip0PqE3VQreQrq8jwo03AGYImH7YvLmWClatWXzQPo
         0SRuhs1Z95yLODA8Wi28+qm1HYUCrZuP6m4F1fVBRiZVnezxckrXvQPAh9y0iOn16Fi3
         yUtw==
X-Forwarded-Encrypted: i=1; AL+hErGBaWCSuAAmT5rbhbFfoA59Kf3h47IjEkN0jhj4BdKGTiCeYEc/+9+QUS+BmfjjQ/qPiQj0XF3Y+5mahA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEPGKo8QTnzslUyvZjjtxzt0SITBx4+cVDDS0g8Q9uB/H/p4wqR
	cGXrqjfUl8AEbZkkhyBuaao+YUjiJfAjUgHwLNs6vLCD9FvS7SeiVFoIVWF50g==
X-Gm-Gg: AZFdTZf6FiTsudo1WFs+zAiGqC6/dgJeIXar19sEhLGLX5kW5+wI8YwfIxcGOJyCLd9
	fug3rL93HS05owsSB6SNsX+xiz/7Z3F2om+/n7I10tASsLlf5pmG1t13htifwmy7lQ5rUhi9B6D
	QglWkvFeuYvi2/tIeS7F+oze6T+mogjc+IJXCM9QObSjij12wuoLroGOHoq+EMmYFmFB242ZmQc
	ZvZnW8X/sOuTkGw4nuANYmA480jQ4hJD+PgbP3iOyOJDtipFMqBJCIMeAxPgPpX+ELj15fnHHuB
	v9VcOCXj1yH0y0eXpMCRq1SS3O41dl6oOab9vfuy/tgQ1KlB764vWs3Z+bE2uBJsISXT2sOgTIZ
	BVZTJHvSXumpj7eaid/lpQ7xiWo5epFm6kBprvk3rV/p+Oj8IB2ZXCPv1DMbD3N+nuE5lgjNRtw
	PXSg04UqQtzdogFWNghOE0wvfgXSFJccqUs+jQwcfCLq1Zk79azsyHcy5kkkNAPKPlKn0T8jCyM
	vSqPJKuir1U327kxd4ikdSb+e4IIuPTcSaxahR4QZZGPQPARnVVOzMy1ofgv3Nh65dKtrMel1gI
	8B+b3+d768YDT5HHR6eSfJWp6RCnwGQMbSN1EkHqN+qkyyraqM5dvRJqtGlBSpn2lgHfj2f+ne/
	f5ZuAMMc8piEVxg==
X-Received: by 2002:a05:7023:c9d6:10b0:1b5:3616:5961 with SMTP id a92af1059eb24-1c9b28bb813mr10083623c88.4.1798161504746;
        Thu, 24 Dec 2026 17:18:24 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm43477006c88.4.2026.12.24.17.18.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:18:24 -0800 (PST)
Date: Thu, 24 Dec 2026 17:18:23 -0800
Message-ID: <9e19c0580e8466a7b4a8130661c6e605@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: naor livne <naorlivne@gmail.com>
Cc: lovekeshsolanki00@gmail.com,
	István Bosznai <istvan@bosznai.hu>,
	linux-input@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] Input: synaptics - ThinkPad T490 (LEN205b, TM3471-010) misses short taps over RMI4/SMBus
In-Reply-To: <CA+zHp_ay7Rid02ouFucsuFtx8hhXMqX_0SVehn4Y5pgVgveLpQ@mail.gmail.com>
References: <CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com> <728ed94266ddb69bcfaca30d9fe23678@gmail.com> <CA+zHp_YbGLDNzascC7mDwS5u_Bag=kiV4Q_KB+tRbF=RWNr-Lw@mail.gmail.com> <65a3ddc61df62e23f8f8025ef7b63f08@gmail.com> <CA+zHp_bqDzJ7_WeYBS=CAPT1_qugm5FCyW2cOb1G=LaZdG5UZg@mail.gmail.com> <CA+zHp_ay7Rid02ouFucsuFtx8hhXMqX_0SVehn4Y5pgVgveLpQ@mail.gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Wed, Dec 23, 2026 at 03:52:30PM +0200, naor livne wrote:
> So the same doze_holdoff=10 gives different results depending on when it
> is set:
>
>   set at load and kept at 10       84 of 84 (14 loads, in my last mail)
>   set at load, then back to 0      90 of 90 (15 loads)
>   set later, on a bad load         7 of 12 (2 loads)
>
> So my guess is that the pad sometimes dozes at a bad moment while it is
> being set up, and then stays in a bad state until the next load. If
> that's right, keeping it awake only during setup (the probe and maybe a
> few seconds after it, as in this test) might be enough, for example with
> the nosleep bit. The firmware's own doze settings could stay as they are
> afterwards. I haven't tested nosleep that way.

Thanks for running those tests, that makes sense.

Could you please give the patch at the bottom a spin? It keeps
RMI_F01_CTRL0_NOSLEEP_BIT set across rmi_f01_probe() and function
configuration (both on initial probe and resume/reset), then restores
the normal ctrl0 value right after rmi_driver_process_config_requests()
finishes. If keeping the pad awake strictly during RMI4 setup avoids the
bad loads, we can fix this in the core without touching runtime power
settings or adding per-device quirks.

Also, on a bad load without the patch, does setting
RMI_F01_CTRL0_NOSLEEP_BIT at runtime make taps work again, and do the
F01 and F12 control registers read back the same as on a good load? And
after a good load, does a suspend and resume cycle ever leave the pad in
the bad state, since rmi_smb_resume() runs rmi_reset() and
rmi_f01_config() again?

Thanks.

-- 
Dmitry

diff --git a/drivers/input/rmi4/rmi_driver.c b/drivers/input/rmi4/rmi_driver.c
--- a/drivers/input/rmi4/rmi_driver.c
+++ b/drivers/input/rmi4/rmi_driver.c
@@ -115,14 +115,20 @@ static int rmi_driver_process_config_requests(struct rmi_device *rmi_dev)
 {
 	struct rmi_driver_data *data = dev_get_drvdata(&rmi_dev->dev);
 	struct rmi_function *entry;
-	int retval;
+	int retval = 0;
+
+	if (data->f01_container && data->f01_container->dev.driver)
+		rmi_f01_set_nosleep(data->f01_container, true);
 
 	list_for_each_entry(entry, &data->function_list, node) {
 		retval = configure_one_function(entry);
 		if (retval < 0)
-			return retval;
+			break;
 	}
 
-	return 0;
+	if (data->f01_container && data->f01_container->dev.driver)
+		rmi_f01_set_nosleep(data->f01_container, false);
+
+	return retval;
 }
 
 static int rmi_process_interrupt_requests(struct rmi_device *rmi_dev)
diff --git a/drivers/input/rmi4/rmi_driver.h b/drivers/input/rmi4/rmi_driver.h
--- a/drivers/input/rmi4/rmi_driver.h
+++ b/drivers/input/rmi4/rmi_driver.h
@@ -100,6 +100,7 @@ int rmi_initial_reset(struct rmi_device *rmi_dev, void *ctx,
 		      const struct pdt_entry *pdt);
 
 const char *rmi_f01_get_product_ID(struct rmi_function *fn);
+int rmi_f01_set_nosleep(struct rmi_function *fn, bool nosleep);
 
 #ifdef CONFIG_RMI4_F03
 int rmi_f03_overwrite_button(struct rmi_function *fn, unsigned int button,
diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -259,6 +259,23 @@ const char *rmi_f01_get_product_ID(struct rmi_function *fn)
 	return f01->properties.product_id;
 }
 
+int rmi_f01_set_nosleep(struct rmi_function *fn, bool nosleep)
+{
+	struct f01_data *f01 = dev_get_drvdata(&fn->dev);
+	u8 ctrl0 = f01->device_control.ctrl0;
+	int error;
+
+	if (nosleep)
+		ctrl0 |= RMI_F01_CTRL0_NOSLEEP_BIT;
+
+	error = rmi_write(fn->rmi_dev, fn->fd.control_base_addr, ctrl0);
+	if (error)
+		dev_warn(&fn->dev, "Failed to update nosleep (%d): %d\n",
+			 nosleep, error);
+
+	return error;
+}
+
 static ssize_t rmi_driver_manufacturer_id_show(struct device *dev,
 					       struct device_attribute *dattr,
 					       char *buf)
@@ -441,7 +458,7 @@ static int rmi_f01_probe(struct rmi_function *fn)
 	f01->device_control.ctrl0 |= RMI_F01_CTRL0_CONFIGURED_BIT;
 
 	error = rmi_write(rmi_dev, fn->fd.control_base_addr,
-			  f01->device_control.ctrl0);
+			  f01->device_control.ctrl0 | RMI_F01_CTRL0_NOSLEEP_BIT);
 	if (error) {
 		dev_err(&fn->dev, "Failed to write F01 control: %d\n", error);
 		return error;
@@ -587,7 +604,7 @@ static int rmi_f01_config(struct rmi_function *fn)
 	int error;
 
 	error = rmi_write(fn->rmi_dev, fn->fd.control_base_addr,
-			  f01->device_control.ctrl0);
+			  f01->device_control.ctrl0 | RMI_F01_CTRL0_NOSLEEP_BIT);
 	if (error) {
 		dev_err(&fn->dev,
 			"Failed to write device_control register: %d\n", error);
