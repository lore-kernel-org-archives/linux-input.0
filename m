Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265511;
	b=X8uPBBa6yn3xQt0QixCQiIKWqIj6hycYPnPDWeSFF4yHLEJUBldzXiymVtqZk297tcR4
	 iMYKNANaVUh17lWJ2EZmf67+ChwjGgzdzQFAsUSDpJf68QmKWPEXEGhZZGIjFqHCREX+J
	 jditOa15RZe+2gLiUpaiJm2CEaZiGzKij8wOgUX3gKTFRVB33PnUEjUG4YWtotq9RokfB
	 J9NmWaQ2NVUREMquntF0igBbULrlaGrVaSDYGEYjsXe8YVXdC12yjlvtWyp0UpW9YUUeN
	 6Vk5Z0jeuwm4y49c9y4MLEvJu6e0bZxt895zvYVV1DRDNDaLA47H9VtCHU6/4f3QzkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=uFXziVMOLe5lFJFnEzy5qAJ52nRyokd+05VeeTg4ORU=;
	b=vAYx9cY6+Q79T6MDHBHI69guhmsziNQIoGQgehkeWRfyXUEY0EC1JlsxMIkQnR8U1Bdt
	 qHs9Q7fxoozND1RJYf0qRhsUiSuJ81d3ONFOUGMFmMKRIYKndZPB2Vw/fvfOFN/T59oxB
	 dInJews7ONSp3FcTZocV4/rshjShBPogwK2AEAag5VN9rt/xm9SscgDqwoUvkspyGj+VK
	 UqIbkf/S5lHaDLw5+mSxg4uFCecC4OXhP1cYm8x6mwkJHzFU2PIvAfp5FMiJVa8lrx7g/
	 wfmCHoC8RssvFq0RhA/j9m7iV5+fYM2b+P2Q30hY0QzxyrdCDWj2d56V7gEpes42B6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ve4MHg6V;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D695606A320
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 06:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D695606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ve4MHg6V
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2761c69fbso7521145c88.0
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 22:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798265510; x=1798870310; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uFXziVMOLe5lFJFnEzy5qAJ52nRyokd+05VeeTg4ORU=;
        b=ve4MHg6V3xMoDTj45NSwG/FJPmnqIQ5XYB7laQ1o/fvNS7bJIPsc02GrgRmuE7VaIC
         CyuuMxXnUkTzy4J1G4Cw5HgUKLpljpBfW7EKd1ZLHUpo/woxAo6soWS323LkwLfMxf8+
         ihiAuURHkhdyQtJ9a1r48W+xyVdlxL4/jIo2waIJgb/QeZFoKQeqsJ7/lLp4QSmw1d5z
         qkmQ9uCXAE8VpmHDTBf1PBdekhJUFjy/gU9k3YlKPD/ZyB8OCY2sStJ2cVAl+94/qecs
         yAxWTP1Tcq/AezskZDSZ0qy0Dw1nIRiEDbnfD8ZcIbe1yCMlEDwJXLxFhVw/hcb52SS+
         Un1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265510; x=1798870310;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uFXziVMOLe5lFJFnEzy5qAJ52nRyokd+05VeeTg4ORU=;
        b=QvOOAsECn8e9ueS/7RHUbCs9rE6UZfnLaBid/jjKQQlZp/cpo0CqkYjp6B0tOWVppT
         wGSXWaZVu/2sczmhtXMeMdJC2nafEUofzHT2hJSgNIwhQ9InKmfYMjFeiKXMvVODbDG/
         m69Vi8jQqmrCrBdmYYdFFacfOwkbElCQ+xh8/Zu3OnR//gN6Zo/SJoBEwJAgeJYqPaFk
         6R3t51ZDK5oj94DnMv9q7wLZjrchT7t3ObC8FlbBLiu4dHEynQbSi5OjQIJIJlyuPn8x
         ED7QTLLXOXCwyS/mXLX2cUgmPkdjrQcs1h8cPMDZ9z0NaqQqziKs90j6LYl6CRABY/G9
         JtRw==
X-Forwarded-Encrypted: i=1; AL+hErF0bMp0nPdd2T6uPGF39rPP5yxR8Wdrh5qJA+RwJTRL8SXCdVKy6Q6RjIGAecogdG1slZ2eQhz12OfjhA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG8jML+8HA5iKzi6jvuukBZO8MowSyYm525pxK5fYZ9iFcM3F8g
	WRPQ2OZwH3Cm4uHqpLDA9eZrtxxz3/wkkWkIMKhpZucBtif07T/4pHtqKZK1rQ==
X-Gm-Gg: AZFdTZePI5dtUkmRENl00rcPaCFcqdFLyRw+4Dx5107N1HEpiIM5NrAfbtKGzC4jF4v
	c6MyVLhZhiejREzT+iG6le2aSC95LVad+GAhMWwPG8BMzETRmjLN/xQJ6zJ97Aw6SdoXUrGThsU
	L/febUghZJa0/j2iXKj/6Lves3Z+99svUzNeaj5ev6WjmfpjWHMawy/9CpnHFT+cdHChELfTbDj
	6M/s/ZedGXaexQNI+7b+0JX7e3JRiX54SKmx/51LkrlaaAvjir5BaNjrqmx2y74fgYTU6pGBNit
	QNcVyzzuG34phqY6e7UT3T7YBaI64t0KSiO/uxmRenBduxU/QHTA9b5wRrHgQOnmppPw+RS4XXX
	J1Tc9ZZKOft1W7OKRHrzQ6hr+sMjZ43FXpKJcA7IF5Z5JESvcZ++rxRMcbLLYJ9mFxyUR1LloxV
	5a+hNJkt1Kxn1UdiPXnqdKHHZp4pkjAWqtK3mDxAXN0cKmLA/hnOeHHBJ3ubt2EwH/lVoa4r5Oh
	qMt2XGwFONMIRDzG8prPI1ZMAEmmY9dXYj44dg2UZ7SbE8Y68O6QZ+LX0VXUuTVT8p8H3N/n6g1
	O30BCBiXwgTyXhJqix7ulhkce26+dKz+6J5kFkfM6mH+QxPDocCaGam3zZj6+6eEVWkpxcE39C7
	Y32uj72EuODrUXQ==
X-Received: by 2002:a05:701a:cc9b:10b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1c9b28bb907mr12746691c88.1.1798265509608;
        Fri, 25 Dec 2026 22:11:49 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm73445639c88.11.2026.12.25.22.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:11:48 -0800 (PST)
Date: Fri, 25 Dec 2026 22:11:48 -0800
Message-ID: <0efe21d5e34a67d5d5d04c51f83050d3@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Luciano Nery <luciano@lucianonery.dev>
Cc: linusw@kernel.org,
	clamor95@gmail.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] Input: isa1200 - accept a missing "pwms" property
In-Reply-To: <20261225173501.3334027-1-luciano@lucianonery.dev>
References: <20261225173501.3334027-1-luciano@lucianonery.dev>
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

Hi Luciano,

On Fri, Dec 25, 2026 at 05:35:01PM +0000, Luciano Nery wrote:
> The binding allows a device that has a clock and "imagis,period-ns"
> instead of a PWM, and ste-ux500-samsung-janice.dts and
> ste-ux500-samsung-gavini.dts describe the chip that way. The driver
> handles this case by treating -ENODEV and -EINVAL from devm_pwm_get() as
> "no PWM", but on a device tree node without "pwms" the PWM core returns
> -ENOENT, so probe fails whenever CONFIG_PWM is enabled:
>
>   isa1200 0-0049: error -2: getting PWM
>
> With CONFIG_PWM disabled the stub returns -ENODEV and probe succeeds.
> u8500_defconfig leaves CONFIG_PWM off, but multi_v7_defconfig turns it
> on.
>
> Treat -ENOENT as "no PWM" as well.
...
>     The Sashiko bot suggested to look up the PWM only when there is no
>     clock, because a clock board still logs "can't parse "pwms" property"
>     from the PWM core. I kept the reviewed version, and can send that as a
>     follow-up if you want it.

Let's go with Sashiko's suggestion directly in v3 instead of a
follow-up. The binding and isa1200_start() already treat clock and PWM
modes as mutually exclusive, so calling devm_pwm_get() only when
!isa->clk avoids the spurious pr_err() from of_pwm_get() on clock-only
boards and stops masking real PWM lookup errors.

Something like:

	if (!isa->clk) {
		isa->pwm = devm_pwm_get(dev, NULL);
		if (IS_ERR(isa->pwm))
			return dev_err_probe(dev, PTR_ERR(isa->pwm),
					     "failed to get PWM\n");
	}

And then the "!isa->clk && !isa->pwm" check can be dropped as well.

Thanks.

-- 
Dmitry
