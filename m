Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337328;
	b=prVnv9tiinCtG9OqSo3WHqqQzRjXoC+7hLMNhwskZsPDdClTQWXkYV4DY6rCVXGvgv+V
	 hqjZhENO/7sPAgyz2CzZ6ry3vDXXHS18e/wWy1PKXc0iDdZiYfgq64WVf0FB48i6KrVz3
	 7Jk4zuYl2D4ENlg83qYy7VleGFU5alrBK58mm7BkYlU6/TeyDDCMn0XaeRpm9IvIzjpdV
	 c/KgUG9Ta7Xn8OkLoTrV7SxKH/V7RUwWiwj5coweQUQM2ETCTDq0Gf6mgBBcEo3v8uAp1
	 OwdaHNJiHCINt+uvM4Hr35j01qfv5jhCbNONiTafZmoVrD68sBnqG4uszY9Sapo2+QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kgXIwT8yzsQ06Xw+azyZl2J3pHJaX1ZNFX6d9qp+zcc=;
	b=uM5pgwfgrdd4lxdF08rAHNzI0lZ8dTrCRCAt83PbauCd2AOYkWcZudiBjQP8z/4wTuy9
	 RRaVvVIWftajC9NnH9wqOzl0LZ8csIPnjGrqwJPrlJ19bx34IUkQvt3x9Dxslu77xw/QN
	 8GJxWoK+yVhTb5q86n3FCrDDBXr2Nbu25DmIh4B3tdsJDjezYbsz9Ju6l1y5fCRXyDgjb
	 4T3K84Fw/Ox3K9RtSaXc4Y4U8x33PrgM5cnfiitLJCVQPAHIcgOaV86AqqEoF+ZZeNb7z
	 jTlkl7Xs4+i2+THgbtXcGoxrz8cqLTEexQwzxrHql5BEQ9zgt7ZO9gKdYvQznH7jxZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaQfwMsL;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3862606A31A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 02:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3862606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaQfwMsL
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d03109f4cso3760359eec.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 18:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798337327; x=1798942127; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kgXIwT8yzsQ06Xw+azyZl2J3pHJaX1ZNFX6d9qp+zcc=;
        b=kaQfwMsLbMGbVJsJWDSGarM5PQLgfP61ZWrK1AkIIO33sHC4nDIM5RNleGOYpCxwYJ
         eZwmbSDJefy2S6vKQkBsSArdsIs/l82y42wUN+A7/EWM9l+Kk6lMHBxyOyMV68XBLbnF
         cE7Qe303Z38lHqFA9j01NivlvF7zzqiIG7DUIvaY/cuEVKbuoVbVulPTdURpcc6W+m5O
         6UaG0T9E7Q8dJymJWMPAzd8hY1gQx32NFq4FXeWsPdaBniz25aNNYl75fgDRIgIDK2eF
         HdIdHPIfrGK+EGxyUXibYqw5iEYgRAc1ijKYoro6Pk2kxis2j4ceLYVPwhCL2clsPdMW
         Z85g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798337327; x=1798942127;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kgXIwT8yzsQ06Xw+azyZl2J3pHJaX1ZNFX6d9qp+zcc=;
        b=wCHe2cFk6I/OosWh914xzKI7m//7O9Or6fPEtqPkk7eVhG2UreJ5Tsz+lq1ZOxEI/8
         bmf9GzGZsbG3CxzjAXYWZ8WEsybgNMdxH5OUAbNslEir4Vmv+0tnLDdMNnRSGN2XRVdS
         ECM7vJmCZPvA/l96LbN4Th3kApQP4lQ823IfsecoDdrJk1/hVB7egmN82FLCt5/3s4pA
         6saFie0xbBFnE25qon7XQoTTXwwkllM16nqx5jlBFLFpZ3W7zVFibs0xFjp/IpZ6A3vz
         u62Bqjm211JkUWVuxiyET6EllBiGo6RPoj4jYN02BPcjd8zzrA7m3uz69CWbd4141UUo
         Ov1A==
X-Forwarded-Encrypted: i=1; AL+hErFEO6vaR240GnIVMXXyVvFy09Gv/iX9xKD9/k5Q8yc9pWZohNfLk8QIx3JjDXtVOp2kIIaer+gDYrTtVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGiVGRs6DCvX0iLMBv4jKbfWpE06J/ShyHUexDgf+srY/n57SM
	OE9tSkN4FIHGe6wXazm+Yiw8YspwoThijLyOEHvYTQ55xI2lr6E8I3I3
X-Gm-Gg: AZFdTZeLpskjUkixMmMIfsIlIXMmpn5XFtucrWu2j7PpG48hhfkSRaIzdEjKr8UsQha
	SmUJeJaVePOdTO6wnz9Oww08KTp184M1D7H8RuS2o/1/dvxBdfdH2wCgwwgJr47cyUJFmMl/9jC
	NBjqg1e7rXkqdqWCZZeIp1cHdBZmR7NzpU8SDmLTbxThuomVwfSeEW9JQkrK8a+mQIP2jP5fWyi
	/cKePImZCCUzjT0FJ1B/CNoXRh+qCAJZKZ9Fc9QxWKHhMJ/ObnPCngnwCxB7sXtt/bc1iznRA2c
	hjC9dclh1WChB+LGGuT7EK4VDMkGmqDjJ3a8uVO/owdq1vDeBLADL6e77OtqiIZRxbb19ugzKy/
	FmKhyTw8ga5P7lLqVWSyRrrZkBnGRuKY7BchTA3dkkLgYq/b9BsBn/G5VVrOGd82Qu68QY3WqHK
	UapIVSYH0z4Ov2KHc07O+VAeAOB7sGoR9kCyot+LNUOdBCrd4DXfIrB5OqGaWQSb4ph1rHjUTaw
	Y7sKOt+QySHeV+myXZ06BdrXonU/8KJXiP5LzSW8/4CcYHZq/qIv3Tc+cpBgXCnewZtnAZBPhix
	BILK2ijATumq79Hfg9Owqyh52lBnw4xLV06I+Vx/sUW2oPqoTnksc6FYaMbqrAU1/y2Jw7RJRmQ
	mUyWCpxH6YBdRhDM=
X-Received: by 2002:a05:7300:d505:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38b18309a11mr22944747eec.21.1798337326850;
        Sat, 26 Dec 2026 18:08:46 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm91020542eec.24.2026.12.26.18.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:08:46 -0800 (PST)
Date: Sat, 26 Dec 2026 18:08:43 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Luciano Nery <luciano@lucianonery.dev>
Cc: linusw@kernel.org, clamor95@gmail.com, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] Input: isa1200 - only look up the PWM when there is
 no clock
Message-ID: <azBzJ8u5Y3SpS1i4@google.com>
References: <20261226123506.111265-1-luciano@lucianonery.dev>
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
In-Reply-To: <20261226123506.111265-1-luciano@lucianonery.dev>

On Sat, Dec 26, 2026 at 12:35:06PM +0000, Luciano Nery wrote:
> The binding describes a chip that runs from either a clock and
> "imagis,period-ns" or a PWM. ste-ux500-samsung-janice.dts and
> ste-ux500-samsung-gavini.dts use a clock. The driver handles this case
> by treating -ENODEV and -EINVAL from devm_pwm_get() as "no PWM", but on
> a device tree node without "pwms" the PWM core returns -ENOENT, so probe
> fails whenever CONFIG_PWM is enabled:
> 
>   isa1200 0-0049: error -2: getting PWM
> 
> With CONFIG_PWM disabled the stub returns -ENODEV and probe succeeds.
> u8500_defconfig leaves CONFIG_PWM off, but multi_v7_defconfig turns it
> on. Neither enables this driver.
> 
> Look up the PWM only when there is no clock, and treat every error from
> the lookup as fatal then. A clock board no longer depends on which error
> the PWM core returns and no longer logs a message about the missing
> property, and a real lookup error is reported as it is.
> 
> If a node has a clock, "imagis,period-ns" and also a PWM, which the
> binding does not allow, the chip now runs from the clock and the PWM is
> not touched. Before, it was put in PWM input mode.
> 
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Sonnet 5.6 subagents.
> 
> Tested in QEMU with i2c-stub, a fake PWM chip and five device tree
> nodes. The node with a clock fails to probe without this change, and
> binds and plays an effect with it. The node with a PWM works before and
> after. A node with both runs from the clock with this change, and from the
> PWM without it. A node with neither, and a node whose PWM has no driver,
> do not bind before or after. Not tested on real hardware.
> 
> Fixes: 8fc62e1d7429 ("Input: isa1200 - new driver for Imagis ISA1200")
> Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>

Applied, thank you.

-- 
Dmitry
