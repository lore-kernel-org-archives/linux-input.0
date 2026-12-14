Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218982;
	b=5SOHM4HMIhEkTx3cD5uFE3vglGF+3mNbw5K03Bje0/VJl9y5hUcZsll5MH0w1+SDi4Fc
	 cxRLdfKQ70rE76CZqphI8mldnMmnd1JDaCjSrKBwlFgNHU9Obc0/xQ2ezncPL9WJ6WXrB
	 eWXf6t+I23qBhgqCFWrrdsIoNOHPVLM92w1oGvLZlOFrxvOV3Kczg1Sl8L1q+XJX4kssO
	 AgXSKuCs4343lBFsoOc3B5vSkplli2qvNRvvNz8WfnLLSAlsoaRFiR25D+pjfLBmKQg8p
	 4qo6sdNc79sMb8LnvrAhG/7rVyWpwQoAkDRjpVTYB3IX6fXAL7mAtfgIzwYETEGq1HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=eVxNWHBZWEGTEbgJKM9kNR4juYd/bx1G7/axFZuUyaQ=;
	b=ruESFX2BRKCT0Kd41fKq9wY5bke37VgvjktjjcV0xTqQRnG1KTwUB4rGH+XwDh7n6Go8
	 lRUhCopEeaTDp2kp4rc9Tws8OwNPc+Lvojrp0yop86bV+NF/IRovifSqFvrFLLGiC4irW
	 hU5qc5tH50KaJCdh3h9XX2rJg+NaGAyC8XOVn1QBDdS7t+hBNiyA2woZOhd2YIeTa0wW1
	 fPvj6nFqfnjPR85+I4gdhUj0ozr6nZL/Ie7gFsPC5ZCZ6EsHTH5uzj4VQ812AvSrKGFjz
	 ZILWZhS4HbGVq1OcMb0NfiJ3dTLiWwaNwzI26gXN3jbCFCxj7Htfl3oReYL8rdu7GGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="adUpz4r/";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C666606A31D
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 03:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C666606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adUpz4r/
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso5294398eec.0
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 19:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797218981; x=1797823781; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eVxNWHBZWEGTEbgJKM9kNR4juYd/bx1G7/axFZuUyaQ=;
        b=adUpz4r/FgaGFdzPu+8CYpJXN+tkuUHJUZ9dBKxkcomceJ7P9lvPT0OICABuXnzepJ
         W0BjerABskYt7HHTEhLbF1FWibAsSxwwtJEHWRpw9uJXKrjjcth1CYgLeL40wUwbUXvs
         Zl7mA/HGq9MjTlbGCP7ysMXXSrsE2hdH+FACVpUg+y4QM+qvjSplBwvwvhJK93ZCISxK
         nlpttc6Cm2TrADyYT4qZ9kC9mGlrIkyQYXXK/flhjaaFbXNL8/zBT11uSL+hXXh7lSNI
         wjsG+JiL29mCM5CV6Zn1UkEeHWAdI8Dt379ghXzviDxIaehTr9+dtu6u/RfEJ1sC09yk
         85/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218981; x=1797823781;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eVxNWHBZWEGTEbgJKM9kNR4juYd/bx1G7/axFZuUyaQ=;
        b=AcrwGnPvWZEHjQbiE70F5yTQYOsEUIsAP6EwJV14IVrT0HCJmOGjOBhE/bPCqOBZhI
         VuIqPPBwCvzNaWkSd7+eAIgUNxE1yvOQZd7Y2kvq1HfgXQDwDUk32JO0AJ7dbL+ytIHy
         namwo4VgDv4kqFCPy7h4o9fzS+gWXuom8/8Nd7LeY3poJnGkwbzgWUBacj0EFPOUx6Qz
         ioHviwJTtuwiESlJjluP6ay+RwxY5el/4D19O905gN/9AvS8gGjRn5/dqs1geKv/syu4
         blLv8YvRIkR+hGG7tZSUFDI36D2kgo8KZiixMcOWK6J9U4Ga9uQhQiuDg9EQXkmT3ige
         yxnQ==
X-Forwarded-Encrypted: i=1; AL+hErHYYRA09ElHb0SUCbRUIFXDPRXZLBarV/sa+obu5YZ9qWSWryo88I+cU1lAEGtrbj7H0f3nFbzrh6p0KA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvCYYdBMcMaVxOdMxmQ7CwyERB3aqTah3iEI+3RoNBsLQAnkw1
	lbynopn+t70xeO/XIXQ+Z9PCEeQdRKQc1t6HZmLJFm77L7mDEDILIbti
X-Gm-Gg: AZFdTZdxyYqT7BX6cJ6mtYj1OKPy2H4wo7V++ssqEmcUla13Rt+vsMnEq3Oou7Qeye5
	oh+ta4TbOq8Yessz7SdqsyBVCyeJCu1mxWV/KODnQgN++yWFpLPpsbGWs23yZVRHcb6urDkawwd
	g+spw8RCTJupvZY2WxHjMp05zFygVmQXuEWM6FtVJPUvUH7lhuJ7cmCb4lijPLTThuosAQmWoyV
	G99Q9KZz4SYYUdL1zDqVQsyZg/Y2X/IDedCbTLpvG4wLqKfG0rEZocYBU8qQBaDU1P9oczKHQI6
	BUP8sMU/VETdwiSLMYwM9Cxs1hrINusWuhhA2g1Q79DwLqpB8d9juIbpcbnJzm4eiefOBzTAASj
	LPwaiqYz0qTOeErbCQIfnqkks/xe1NN0+fpssEdNxJjPE+Tp95o5LSFLfJBuJFK1WAX1SHoi+OK
	BMlbe3u2C3YBcb0C191scf+FL/kQFGO77u1f6Wrx150FE1Oh5VxbD+qFjj892dWNUzao8rknjxr
	XjDlp6xkKH7KRujXLgcNhU0a9HDvsJtmz4PxNdYuaM9hzYr+3d3pxrGsm0LlF6Iy2VkTG6PrWF3
	nlwHCCU3z7UWhzIbfuSL8Lu8Bhdzvt4GHxX/WsOFE/Fpdqi7fJGYjkrE4Nf/yKjNl5ZT
X-Received: by 2002:a05:7300:ec09:b0:386:b950:6ed with SMTP id 5a478bee46e88-389f6479526mr7600831eec.38.1797218981314;
        Sun, 13 Dec 2026 19:29:41 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm26598971eec.7.2026.12.13.19.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:29:39 -0800 (PST)
Date: Sun, 13 Dec 2026 19:29:39 -0800
Message-ID: <5e37b9c6194e0ad82890e401e72f5e85@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Job Noorman <job@noorman.info>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	~postmarketos/upstreaming@lists.sr.ht,
	phone-devel@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 2/3] Input: himax_hx83112b - Add HX83112A support
In-Reply-To: <20260821-fp4-hx83112a-v1-2-474941bd8860@fairphone.com>
References: <20260821-fp4-hx83112a-v1-0-474941bd8860@fairphone.com> <20260821-fp4-hx83112a-v1-2-474941bd8860@fairphone.com>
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

Hi Luca,

On Fri, Aug 21, 2026 at 09:12:19AM +0200, Luca Weiss wrote:
> The HX83112A touch controller works nearly identical to other supported
> chips, we just need a small dance before we can start using the
> touchscreen.
>
> For that a new 'init' callback is introduced to facilitate that.
>
> Assisted-by: Gemini:gemini-3.1-pro
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
...
> +static int hx83112a_init(struct himax_ts_data *ts)
> +{
> +	int error;
> +	u32 buf[2];
> +
> +	/*
> +	 * By default, the chip boots into safe mode. We clear the FW ISR
> +	 * register and perform a second hardware reset to boot normally.
> +	 */
> +	buf[0] = 0x9000005c;
> +	buf[1] = 0x00000000;
> +	error = regmap_bulk_write(ts->regmap, HIMAX_AHB_ADDR_BYTE_0, buf, 2);
> +	if (error)
> +		return error;
> +
> +	himax_reset(ts);
> +
> +	/* Give the MCU time to reload firmware */
> +	msleep(100);
> +
> +	/* Enable the touch algorithm */
> +	buf[0] = 0x1000748c;
> +	buf[1] = 0xa55aa55a;
> +	error = regmap_bulk_write(ts->regmap, HIMAX_AHB_ADDR_BYTE_0, buf, 2);
> +	if (error)
> +		return error;
> +
> +	return 0;
> +}

Could you please add a small himax_bus_write() helper alongside
himax_bus_read() and define symbolic names for these register addresses
and the magic value?

Also, does the controller stay powered across system suspend, or does it
need this init sequence again on resume?

Thanks.

-- 
Dmitry
