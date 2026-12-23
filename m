Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993285;
	b=tjvR/Mw6D0J/0aUj4l8xMzMhuefLB+LEZySCzd41LdAvTlBNPjYM07pskdYHajZuIl5E
	 ZPwqdInNoxQJxWTw8S7gAGeP2o53l35g1d5Ds/Xld0gsrrd+BuO+Upi47R9/AkD78rXX0
	 n2S8ZpeNg4amt27fK529RJiOPbFB7kgeH4jwTQbMB5smcqB2vIS4J8VXtTSaP0TYOzkzG
	 WMFCuVFRYUlKBfdqQkZNvqzZKuThrL4ih+7RjDkvGQxd3oVXhtM9RWPT0a1kRc8ZUmm1Y
	 Z9kK/awXn5/dzHAm1GHoJNoUIGX9Vb7oi+K1zz8JRX0dNkhtAk+sxOrwHAZ3CmgCESA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zBHGfcGZXtr+h4WW1tUXKS+TYEeac53Dmwau7qzNOq4=;
	b=GoRmMIFtvNl6z94VYFTxXkXQl0QIlOIiVSuxtD0Z6kRdamNbRHqUANe99XSvrUGSPv3j
	 seEtEoMzEyNOtWhg4lp1nzZmRSTH9IgaZbPeBoYTxDgFNZBL6Z67ivL7suBulOxXbU80h
	 ZdSD2zcQ49xLXAnUWCxn606c5WS7by9Ph/quoldl/sLluJ4Hm0MCDDdbuTI/8IO0Z0+a/
	 adhw9k5VkzBuF1o7OXWmNT8JkDO+nEyhQJKuj+3wJsxvRaYhp405x7Ktac5eChm7cW97F
	 +UbYfW/DhDs5c7CUe/7qy2kS4+NkZrs9fzjBrNiGSY8E0OC14FTlHeExnpaR+R2Hmfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVcaAKUT;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EE3606A336
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 02:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6EE3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVcaAKUT
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1068027c88.0
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 18:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797993284; x=1798598084; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zBHGfcGZXtr+h4WW1tUXKS+TYEeac53Dmwau7qzNOq4=;
        b=GVcaAKUTiZS8pr4HmpjqzjLjFvf/kotXZLoBRjWIvcydFJGo8ceBxCGvrOrc69WFaf
         FkjmoKPMcUasKIu3HFBJCQh79zx/us1BP5QYTdpuSRwcxGnjJFYTKtsfF4a4o4UthCIp
         iga1Aq+yxhl5tOp5z4y2lSCDhXriywnVOFh6YVsWonCFowMIaUSgATy9BSD9Uq3Q3SU4
         AAS1G/YejCcqQuBVYOo1jHMQWF0lDm4TBmLiE/yEsrUk4TonhmOnqNTkptoiMSAiiBEb
         Lrmq7jJPSj9YYKHRhuJLmBzaWW4XrdFbiqYbUiluSBqSU7h0f5/Rydnqrvzn9NVcZIlY
         1J7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993284; x=1798598084;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zBHGfcGZXtr+h4WW1tUXKS+TYEeac53Dmwau7qzNOq4=;
        b=wFBh6iOvPQgN4eQEXmTD/W/iMVoxuyoa/6lDkQTItfSQVXVAwclG1rEPTPCd9M29pR
         t8mAb69hFriUBAweKY36bIFR4pEA27RERMQoGtukM1NRW1T9dbQTfCB67wXw2uq7jLTr
         up1EwcPIoTU+dOJp527va+Rx7lfm/+WZp3OTxaXcQW0SwdwxVJnuGOyfk7s0w9m2Ve2c
         CWs13cys2h/ACyryaKtWoT0Bhk0TL/xE0h6Srjb0sgsofi6M5C7iY3Zf8aZyc1CKxOk0
         lwJtUUBL+dOH1+8WyV/eEzaj4DJMhW2pKTEfTQd9wHXCy27HDioZATB/43iOvYQscM9E
         yL0w==
X-Forwarded-Encrypted: i=1; AL+hErEyIGBso5wYaCuRWWDdJidCRFltdWIa7O0sOk6xMzUNgc643c8DFXCTuOGiJr0ghCnkzVKvOte8PYTFvg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHs2qTG+aUdtluN3BYZ4K6GNXbYrYOZ2mPqJrdMSiwQcvwffVvG
	ngcwyJiC45xXa/vtBCWl/VlZlFoFrXD88nSftr+QnazldY6TeqOUo3h2
X-Gm-Gg: AZFdTZcRwLCdyVhTkC0EGOWJfbq33aO+CdvUqD9SCcGfd3lTM07Afd9FpbC91GBN9TA
	HqPHph1PoiLD20UKCV0fhvcJ7N5t8hqFIl/yBMpZDIxbzf7LJukgiirkMLvjhzXpFholJLkiWfb
	QksrqIDRrEdMImSgYqW+9g5o/C8SXZzIaaui/w/rIQe1wel5c7mcN5qpX1TgqLMIRyqq+GQlRDA
	tgUKlujz545RFHL+C865eeZkWx6jsuelf760q5AJkQB269BUnSY6HdZla+2u6O22ixEmi6/TaPW
	acpoUMA/pQruNeo+kiJUsMIm+Tie00Vaa0SSTgvxMGz9QojlXRva9t7Ju8f5z3cpZChcayKX84T
	2qzIkb0vekegxNqVNYpJwPTzE1eZI4FZzaEhjm8GfsH+96EoAugl6D7shW9HPg1+wNkjnnUOsWT
	tVg9muk/U8FTyDGLdgf8mBup/6yafUuk1xRvVXM9Zof5z04jBNIjXgCcg4d+BzUwdZSnksInBgY
	AjUXYR/2F9WzWNTl98MJclKCk4hD8Uqof7qMRgBtiwMY7LObAIBr+lu0rXE3LoAgnzxZHnL+Rtn
	doggnQ3u21VhYvM84jBTbcx2BMtoFT/XqDPAmtxoYtSg+sMayZexxQlECkqE+efbjFOtu8kU2lz
	bmhmqpLXl9BDhIot3px+Z1cfpmRy10BETUjkAnQ==
X-Received: by 2002:a05:701a:cbe2:10b0:1b6:195b:e76d with SMTP id a92af1059eb24-1c9b8b31cfdmr3756668c88.22.1797993283821;
        Tue, 22 Dec 2026 18:34:43 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:805a:cc78:fd7f:8838])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm37463208c88.7.2026.12.22.18.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:34:43 -0800 (PST)
Date: Tue, 22 Dec 2026 18:34:40 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: yogo.0917.sabu@gmail.com
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Russell King <linux@armlinux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Linus Walleij <linusw@kernel.org>, 
	Drew Fustini <fustini@kernel.org>, Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, linux-mmc@vger.kernel.org, 
	linux-doc@vger.kernel.org, soc@lists.linux.dev
Subject: Re: [PATCH RFC v4 08/13] Input: add polled SiRF AT550 resistive
 touchscreen driver
Message-ID: <aysx1MHm8LKg3Md3@google.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
 <20261220-at550-rfc-v1-v4-8-15a6f2a10d4e@gmail.com>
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
Content-Disposition: inline
In-Reply-To: <20261220-at550-rfc-v1-v4-8-15a6f2a10d4e@gmail.com>

Hi Yuugo,

On Sun, Dec 20, 2026 at 04:02:38PM +0900, Yuugo Yoneda via B4 Relay wrote:
> From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
> 
> Add a polled input driver for the SiRF AT550 resistive touchscreen
> controller reporting raw ABS_X, ABS_Y, and BTN_TOUCH events.
> 
> Preserve firmware settling configuration, explicitly stop acquisition on
> close before clearing pending interrupts, reject streaming or AUX mode
> at probe, and rely on standard touchscreen properties with affine
> calibration handled in userspace.

This looks mostly good. Just a few nits + what Sashiko reported.

> @@ -119,3 +119,5 @@ obj-$(CONFIG_TOUCHSCREEN_IQS5XX)	+= iqs5xx.o
>  obj-$(CONFIG_TOUCHSCREEN_IQS7211)	+= iqs7211.o
>  obj-$(CONFIG_TOUCHSCREEN_ZINITIX)	+= zinitix.o
>  obj-$(CONFIG_TOUCHSCREEN_HIMAX_HX83112B)	+= himax_hx83112b.o
> +
> +obj-$(CONFIG_TOUCHSCREEN_AT550) += at550-ts.o

Why empty line?

Also this file is supposed to be sorted alphabetically. I know we did
not do that for the last few additions but it would be nice to move this
driver up closer to the beginning of the list.

> diff --git a/drivers/input/touchscreen/at550-ts.c b/drivers/input/touchscreen/at550-ts.c
> new file mode 100644
> index 000000000..80cd28047
> --- /dev/null
> +++ b/drivers/input/touchscreen/at550-ts.c
> @@ -0,0 +1,123 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* SiRF AT550 coordinate acquisition. Layout cross-checked with AT551 draft. */
> +#include <linux/bits.h>
> +#include <linux/input.h>
> +#include <linux/input/touchscreen.h>
> +#include <linux/io.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +
> +#define AT550_CTRL1 0x00
> +#define AT550_CTRL2 0x04
> +#define AT550_INTR 0x08
> +#define AT550_COORD 0x0c
> +#define AT550_STREAM 0x44
> +#define AT550_DOWN BIT(31)
> +#define AT550_VALID (BIT(29) | BIT(30))

Please aling values with tabs.

> +
> +struct at550_ts {
> +	void __iomem *base;
> +	struct touchscreen_properties prop;
> +	u32 ctrl1;
> +	u32 ctrl2;
> +};
> +
> +static void at550_ts_poll(struct input_dev *input)
> +{
> +	struct at550_ts *ts = input_get_drvdata(input);
> +	u32 data = readl(ts->base + AT550_COORD);
> +
> +	if (!(data & AT550_DOWN)) {
> +		input_report_key(input, BTN_TOUCH, 0);
> +		input_sync(input);
> +		return;
> +	}
> +	if ((data & AT550_VALID) != AT550_VALID)
> +		return;
> +	touchscreen_report_pos(input, &ts->prop, data & GENMASK(11, 0),
> +			       (data >> 12) & GENMASK(11, 0), false);

I think FIELD_GET() will work nicely here.

> +	input_report_key(input, BTN_TOUCH, 1);
> +	input_sync(input);
> +}
> +
> +static int at550_ts_open(struct input_dev *input)
> +{
> +	struct at550_ts *ts = input_get_drvdata(input);
> +
> +	/* Polling keeps the interrupt sources disabled. Preserve CE settling. */
> +	writel(ts->ctrl2 | GENMASK(15, 14), ts->base + AT550_CTRL2);
> +	writel((ts->ctrl1 & GENMASK(7, 4)) | BIT(11) | BIT(10),
> +	       ts->base + AT550_CTRL1);
> +	writel(3, ts->base + AT550_INTR);
> +
> +	return 0;
> +}
> +
> +static void at550_ts_close(struct input_dev *input)
> +{
> +	struct at550_ts *ts = input_get_drvdata(input);
> +
> +	writel(ts->ctrl1 & GENMASK(7, 4), ts->base + AT550_CTRL1);
> +	writel(ts->ctrl2 & ~GENMASK(15, 14), ts->base + AT550_CTRL2);
> +	writel(3, ts->base + AT550_INTR);
> +}
> +
> +static int at550_ts_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct at550_ts *ts;
> +	struct input_dev *input;
> +	int error;
> +
> +	ts = devm_kzalloc(dev, sizeof(*ts), GFP_KERNEL);
> +	if (!ts)
> +		return -ENOMEM;

Please spare a few empty lines to separate logical blocks.

> +	ts->base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(ts->base))
> +		return PTR_ERR(ts->base);
> +	ts->ctrl1 = readl(ts->base + AT550_CTRL1);
> +	ts->ctrl2 = readl(ts->base + AT550_CTRL2);
> +	if ((ts->ctrl1 & ~0xffffU) || (ts->ctrl2 & ~0xc2ffU) ||
> +	    readl(ts->base + AT550_STREAM))
> +		return dev_err_probe(dev, -ENODEV, "unexpected TSC state\n");
> +	input = devm_input_allocate_device(dev);
> +	if (!input)
> +		return -ENOMEM;
> +	input->name = "SiRF AT550 touchscreen";
> +	input->id.bustype = BUS_HOST;
> +	input->open = at550_ts_open;
> +	input->close = at550_ts_close;
> +	input_set_drvdata(input, ts);
> +	input_set_capability(input, EV_KEY, BTN_TOUCH);
> +	input_set_abs_params(input, ABS_X, 0, 4095, 2, 0);
> +	input_set_abs_params(input, ABS_Y, 0, 4095, 2, 0);
> +	touchscreen_parse_properties(input, false, &ts->prop);
> +	error = input_setup_polling(input, at550_ts_poll);
> +	if (error)
> +		return error;
> +	input_set_poll_interval(input, 10);
> +
> +	error = input_register_device(input);
> +	if (error)
> +		return error;
> +
> +	return 0;
> +}
> +
> +static const struct of_device_id at550_ts_of_match[] = {
> +	{ .compatible = "sirf,at550-ts" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, at550_ts_of_match);
> +
> +static struct platform_driver at550_ts_driver = {
> +	.probe = at550_ts_probe,
> +	.driver = {
> +		.name = "at550-ts",
> +		.of_match_table = at550_ts_of_match,
> +	},
> +};
> +module_platform_driver(at550_ts_driver);
> +
> +MODULE_DESCRIPTION("SiRF AT550 resistive touchscreen");
> +MODULE_LICENSE("GPL");

Thanks.

-- 
Dmitry
