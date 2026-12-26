Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254661;
	b=owzK3pVnIkWLYY0vo/Ghj+1VWvSH0fFUVtwtDHOUjB7aQD/TAFR+wJu4HRo+ZTyB3xeR
	 f9e8wj8QmdmzD0A36DZddBODzswNYPAcezWcCeidbz908/0gpb8oLTY5u1rAEWG0+sUXl
	 Z2vNHrppP2dln9SzfJZ4KBX0TnPWCj5bxsxt58+NzY6EWGMxs5Xm3CIQnUJRFFQ+zqmvW
	 x/75unEWbER8M1yw1eDjHJG12AmcOEe5XNamogLGuz0AVSBN6XckDe7wWjvjMUB9nan4H
	 +R9cKa4IfrsYIU60Xmrkk+7tslA3FYpaueTNewjdXPomqNw30VDtl0tJGWrgEgdrH3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=a1dKfd6dipR3OtisxV4ZWrovfdQlKfFzsEDwqzRDZik=;
	b=T3dlWWoEzm/2O9t18riWrm9xgRxbPCwszgzApGyw5DfDTKfteMJRMjysipUMH9dKdCSs
	 p0T901h7SP3TSFmxI+WQOXB31P25BsOhdWHWB8V/oTFU9etoj1VgHTcwN6LncccGtbH1I
	 ACkHqTTPaXykaK2R/pRPr8vBXPskka8O/z02ink8TraJ40/uQQ9wAZc1tz2ZZubfBzxkx
	 HeBkrK0jpVpQUhItBVTnL3qCiKXpKfh3Ftzamnpa54a3kgn58vWaZibbNDTAOCkSxgaAm
	 dk6/Q5fKB4eWSjMKRVdfQYnAtjQlAvVbuaXsC4RRgZYUnFCgbhpnnQv3sxcxR7afRig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wFz9v/x3";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15348606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 03:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15348606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFz9v/x3
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab58f2d41so8859985eec.0
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 19:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798254660; x=1798859460; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a1dKfd6dipR3OtisxV4ZWrovfdQlKfFzsEDwqzRDZik=;
        b=wFz9v/x35OvB0W8/rJV7ev9IYKWlG5ng3dbtNZloIldcSk2Eb9U2us1P3fJigaqFjK
         5aClc7sWe9s8qkEAw4a2R9/fciX4SxqZfpJl4eGOre0M7A/WJBLVOL3lNVVPoFSILR/w
         S3+KN4lyP5fgzz8UxVJQ3ByaZHJ7lJOlKfIfD7/KnrQOjDHJ0+POnKCPq19EdPpKloZC
         XTb5g7uUT2nIzsy9NVpxqCepLOvUZMJCgnNFE890aPCdiUTVsXf536/pl39kktVBYi2a
         PXpJ/wq6DsRVorh5J/HhNlrN8lzP2wpjzs429WTFw6Te6Pvnn4Nl/OOBL2qwZh5AXqLc
         /iaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254660; x=1798859460;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=a1dKfd6dipR3OtisxV4ZWrovfdQlKfFzsEDwqzRDZik=;
        b=C0WjZtbAc1YnvCEVmPXfj03QnjLg6EZxdScjyb7C0iTSfFdifgbMq7z5AvFbnPoqkd
         86VsTMKWKcuXku0x3U0CwTgwFd2V8FVCIthRnR2OH2yguC+3Rwp4Cyj3/HFel3O6yXsq
         0m7pV+KdPc6IIRotqO1dRO38ppBiCqXavnft0/MDb9AKHiI42DfLvth/qLf6lDNVMERG
         q8s6REWj0MoJyABD6yIFz6OQE6vOdlMf3PxjvaaUaXl5TnepE5hWCUoCv5eKD8g0dzR0
         /jg9Q3szrvQLhnTbqgPXXU6rvmyp4wQVw0GfpkoRPTxSGIt/i2SoxJPp0nKIslbvsoo/
         y2jg==
X-Forwarded-Encrypted: i=1; AL+hErFovtKgetPI/Z7a0AgNlxZUtZtFLYNbFbfPmhMbR56v1FvBdGPqcaaGtLetB7QwxtRdA0VrdVpJSsV1yw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEb7Gtb70IVFoVwxsxcI7wIj5fbKiyBZac1wujlzZNH9gbYij8N
	0XB1dQ1fKA60rWMhxVhi1CYhw4T/hM+aD00dD81ihTnzpLViA4TAuFq3
X-Gm-Gg: AZFdTZfmeof6g8nqrof1hO/QDStv+UX7xafXZDcwc6aW4ctmn4NJ5pn4PS0OpP2O3PH
	jtOCESIcG0YEqH1W4q5nglWPH0iJTABgv5JuTn5RVIUUpYKc4pVoDSEs5SctzeAzhba9A5zVAe+
	vvqw9V88He6+U9WtiSa3UZdQ2sN7k6i0LbKuiioXQHXe7iL6IFJrNdXYDMHSgNQ1olU2tYHuanQ
	Kuz4tY/uI05DGdPrgJtc0f9UvoHhBGtqX1i9VbWKssW51uiZTiPIAGp83lQSoADwaJCxolftd7O
	PyJYVF5FQwzy3ry8gwAAeV46C++PfSL8CTq0mko4h21R0S/qeVrhZHDEXvgYGrw/fH6U84YMB9y
	Yc6B5w643e9caCevbEinqr8fLplT05wPhFeB7QpyP5du2+8qONjdE1QR7QcHKS7K9F3TzmKcHOw
	cB44P86DdcyzfLKbX3ZtTpKOMM8XdmrfsmM9YfwJ9OLabsg8LzqiZ/a6SLzByMiqhkATNxjGWT+
	xT5iH+OurwyehhrC+Z+QeAvppJ2Ng18vAN63sq5sdXrfGZ61ZpjcT+BGoQq9Sfg9NtUmqYVGqqO
	8lMPAj2bRoaWXGDrYIVAIBOBVH8f+kGafLEOLHXpVKRuIAxSCpjkwNInNuvHBzWZR4cuaNtDzid
	QsoHNAVUFusmBIw==
X-Received: by 2002:a05:7300:6d06:b0:38d:a31:3aac with SMTP id 5a478bee46e88-38d0a313ec9mr16624217eec.11.1798254660000;
        Fri, 25 Dec 2026 19:11:00 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm986504eec.17.2026.12.25.19.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:10:59 -0800 (PST)
Date: Fri, 25 Dec 2026 19:10:58 -0800
Message-ID: <66682413626cd834d69617b488533fc8@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Kendall Willis <k-willis@ti.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	francesco@dolcini.it,
	msp@baylibre.com,
	s-kochidanadu@ti.com,
	a-kaur@ti.com,
	s-tripathi1@ti.com,
	vishalm@ti.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v5 0/2] Input: gpio-keys - support wakeup pinctrl state
In-Reply-To: <20261117-upstream-gpio-wakeup-v5-0-0e10aa2f7c1e@ti.com>
References: <20261117-upstream-gpio-wakeup-v5-0-0e10aa2f7c1e@ti.com>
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

Hi Kendall,

On Tue, Nov 17, 2026 at 02:37:25PM -0600, Kendall Willis wrote:
> Add 'wakeup' pinctrl state to support separate pin wakeup
> configurations for GPIO. Upon suspend the 'wakeup' pinctrl state is
> chosen if it exists. On resume the 'default' pinctrl state is selected.
> The 'wakeup' pinctrl state allows wakeup from low-power states if a
> specific pin configuration is needed.
>
> On TI K3 AM62 family of devices, the GPIO controller is turned off in
> suspend to RAM states, so no interrupt can be received by the
> controller. This prevents system wakeup from low-power states.
> Alternatively, the pins can wakeup the system if a wakeup flag is set on
> the pin by using pinctrl.
>
> A corresponding device tree patch using the 'wakeup' pinctrl state can
> be found under "arm64: dts: ti: k3-am62l3-evm: add wakeup-source for GPIO
> button" [1].
>
> Tested GPIO wakeup from suspend on AM62L EVM and AM62P EVM.
>
> [1] https://lore.kernel.org/all/20260912-upstream-gpio-wakeup-dts-v1-1-2057d76c63aa@ti.com/
>
> Signed-off-by: Kendall Willis <k-willis@ti.com>

In patch 2 I moved pinctrl_pm_select_default_state() after the button
loops in gpio_keys_enable_wakeup() and gpio_keys_disable_wakeup(), so
that teardown mirrors suspend.

Applied the series, thank you.

-- 
Dmitry
