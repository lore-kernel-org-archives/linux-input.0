Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526805;
	b=OKwLK/631LEBFsLKjgWBqpAKFxAO3E9nfjY9v7J52zT08M2ZtWZrPexhO8DnOUjlrQ+I
	 JxKTo1W46sNhR5gjR8RCp8bOCWeukF0H+V0b0l/TxXroNWG8lZSSagc2yP2kODlq9jgNQ
	 4vbVWBZ3wGqxOe4i1EIjrHjz58yNB7qiwJANaG690IvsoCRYA8S3rmPIJE6Y4nHth6d1G
	 70YROwAkVe4abEkT0F7vUedRrv5HQDupfKQtCKcLDVnOJSckJesTE9eGLW2D3p0xx7DMh
	 zR/xvSnpqTy7EQnshu1DIW01WrDIl6+owBiBaJptMPuU6TmbTTYzdRkU6RRbNEw+7/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZaShBfqHtn2nY3TQ42LIbpMc1CCBCEdQHsNGoyuXhnk=;
	b=izAnemUiTRcahkbVNYR1WLb4yEGDoc5K8mTMRWhOycH3Ng+SDqmAdz9x+bs2nSgYOqVo
	 62NOyxLQiMmT7pulUaMjHoW1LqRuXK94rOO0RZh0yeS3qIGVtwCEnMRHU1/uLgrO3gWbb
	 9IP4aMfmiX44HPAbEGmSiPuDTq/4JJocBsDUJYIL5sThTYSvQ9Bw/nho2DGIHlF2mih8E
	 0cceji30n8CWTzlF5goH5CTWyf46xykjtu/9HEx/IQJvIUoVUt5p7GujRLVORlN20OKgH
	 zWBlBPlh5IKDWhOTBvHTCbicoLBiAYI3cguqV+1U7lZhkNnuzxJA4aDFEh0VGSYlZag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EI3G/tja";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB44606A68C
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 06:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB44606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EI3G/tja
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa699ce1cso10045705eec.1
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 22:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526805; x=1799131605; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZaShBfqHtn2nY3TQ42LIbpMc1CCBCEdQHsNGoyuXhnk=;
        b=EI3G/tja8cQlbsiAKiJJ4O2/OO2xTmsbc2ATyxE102dZx1xcV3jQEyanwnACV/ZAkj
         LCqnCyuuD9A1x0OJDAHBuQpYDfD3wIvPYdppcHH9uCZodIe0oHlkaG2qCqghKqDcFn2a
         CtJrSXr15yYsiySHItFpmO78duCFNEqUWNNKYIpFJisdcZpRcfk2A7c/qcKj2p9Qsdfu
         htdng46ndmXeOlFUHyKO2pNvzckwCxoBBRqoQBO4AiqT92f8pR8kusFR0Y8NOxRU0bpC
         CWK4mdYHV756be78nJ4mXPxwgFwcwC1IIn9V9HWO5HLtku0wTw+E5B9X/CjoJ2o+cJZj
         68eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526805; x=1799131605;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZaShBfqHtn2nY3TQ42LIbpMc1CCBCEdQHsNGoyuXhnk=;
        b=FX+084eDgkF/G+HPzW1yh0JdrgvdvPyODCSIpaWlWgzozoBjBIut6ZnvwNaIJEFptb
         fAWN84C8RfeTjxPPXeuZk563d27GWJoV2d1eptLs+xu0tMZ/xRzVDxug5Cb9DnEcXpR8
         KRIahj9lzJF87fDnNec+8gNCMQVGfvPExoguNvrH1dfnnGAe3StVuZzndYp5Ill8ZgpB
         Aj4/2vrvuIPjwG9nq9ZvAvX3uszmHhCKjMYeJYAHs0XELxUyD/Kb8qHSNCLnG3rFF/Vf
         mov3Da2hUxdZ8FvDR3YY61vU+yixjp88gojABfgJYdT2LtieOqYd+Ml2todJ/RLRVsh0
         y5DA==
X-Forwarded-Encrypted: i=1; AL+hErF7DNzsWmE5GcQ6iJ+NTai6oXTAHBvU/kUd6QMc0KUYUxSDxFiSRLffpeXcduzgVRSLARFGvKS+nFuVXQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFSH8tQSSDybEgobK4Ekyy+niXZUiHSTufNbhX27ulIQLQiL06m
	Mr+4leX9Vuy71vdd4qaeLTXn58Panl5hMo5kN+wL0YmeQAWdSXUMVBR5
X-Gm-Gg: AZFdTZeg+iM8FYlRcMLnpU7pJFn0WK+MYXUkSJl2VpAMooLZvQrd4PCAzXezkks8Cnu
	g1Ve4+EmlcJ4RmboRmv4xA7zvAwmd61+hJ9OuDN9E21oKhQxwEh4x9IhWaYnJUICzZlvx/kxFs1
	IUeZL5o84IIA5CYqB2OhnsCnN0SC/6pHYXNV7DO6gUl8rhSeNviLUC8Ajm0IMbJqD8hpeKhACVV
	4cCKIMz8JZSyStFACyfJzxfRZEkpXTTSgjY6/xzPcYapC0STxg6sFoqjhfFx5vJmZN3wGD1IWaY
	sswYJQh53McEyiVJ1ORZ9dUqtygLuABDcsko2YQPNP3hr1rNh5mAzUOy1OEDZKTK0cGsKvqZNFP
	dxIKVLfvD4iY45mccIu9OlBaLNXvVdveLLkb3qwijrTvSesFkDydJ6m5FiAQbuvF8rywM2qJSZx
	Dv8vNaOVgnj9giNJrTiS2Axpn9IeAnCF5YHD/DIus139EZ54wN/LiReAtfIEWOP7vA5fLO2I7wY
	bXfVbpj3QlGEOhsCeffhVByeONiDlhuVRWRe+HldvQBkRxeX21DHm8rbUu1lyvWoxZjVR1amSxO
	KhI9iRE2yLm6weMby2vwsUSNfaPd7Zv4Txubior1leqpYfdHpQbc3UmrmIC1EWP7vjMZ6kA7GkI
	X68xmvSvbNoBq/LEi
X-Received: by 2002:a05:7301:9c87:b0:38a:c7c7:8f5b with SMTP id 5a478bee46e88-38b27880cfbmr30025016eec.12.1798526804593;
        Mon, 28 Dec 2026 22:46:44 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6960:a960:f197:a848])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm35820131eec.21.2026.12.28.22.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:46:44 -0800 (PST)
Date: Mon, 28 Dec 2026 22:46:41 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: tom@tom-fitzhenry.me.uk
Cc: Artur Rojek <contact@artur-rojek.eu>, 
	Chris Morgan <macromorgan@hotmail.com>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] Input: adc-joystick - invert using axis code, not
 channel index
Message-ID: <azNXTQbx1l9MDi8a@google.com>
References: <20261229-adc-joystick-invert-v1-1-4c5d87556c34@tom-fitzhenry.me.uk>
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
In-Reply-To: <20261229-adc-joystick-invert-v1-1-4c5d87556c34@tom-fitzhenry.me.uk>

On Tue, Dec 29, 2026 at 01:58:36AM +1100, Tom Fitzhenry via B4 Relay wrote:
> From: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
> 
> adc_joystick_poll() and adc_joystick_handle() pass the channel index i
> to adc_joystick_invert(), which looks up min/max via
> input_abs_get_min() and input_abs_get_max(). Those are indexed by the
> evdev axis code, not the channel number.
> 
> Pass joy->axes[i].code instead, matching input_report_abs().
> 
> Fixes: 6560cfcfb465 ("Input: adc-joystick - handle inverted axes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>

Applied, thank you.

-- 
Dmitry
