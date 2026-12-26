Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252155;
	b=QyQX90GWxZLqghYcplVUXz96MpHlJbfslhmf32BOmXa9m0H2joHLPxgKa3BCzsJZhsjO
	 Ro9l2KCVHbObhX7a92s8OnVg0h7vGNw/oDJghT3/4IvoKGOOn8i7GDRnAZkIdQdu44V9d
	 LKbwd6lNwcsWG3c33AbtrMnVN5HdnpdWog3XM9g0MJ3x/5vSukApqe8Vq0RT/wQx6dz8g
	 E+tMk5s7WY3YTJVvn6FdErVKgoxnxKBhcmpZpmNvK7MCbwNYxZiy76Qw/GQ5Mi4K35qK/
	 vXgImvyhJzkDcg9BDuHpXns3cZ/rUBsimTIn6KzTEPBDwePKbGk2Bk6L563/MqFjKug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=qCaUOkG7EARkg206x3tNcDebPh1SxC4f2aIduAgX6kI=;
	b=mV9h+r7Wz03f6yXKjYKi8wOGrqbjRz/1NlR/hC3Gmjes2c4qufdHfHT4Pb7/qQR89dCv
	 eOFMbddSIWBhGekbCPdDfQ1dLzMZBIVtws9bWipv/l5kmpu204f2RXaHXBIeNPSuVIOl1
	 J5dosGZs3QsJU3gn5HGS6keXmahi1EjGIXA2KnOgEBCBBLReTKdAbyn8EKw2iaKVEQG3h
	 qM2SGR7x10tIJGi9K90hEoapEKNpOjDGgKqRnyc7R1ex3HByudsH50Lr7gyEgI5kCWhjN
	 j7loRsTwNpzcLfPPpo8167Cb9QoLg7CVJF2DseBEdZ5rSNKvNIozilfKasqbVeygPeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmucwJMH;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9F02B606A320
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 02:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F02B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmucwJMH
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38af265f23cso8046965eec.1
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 18:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798252154; x=1798856954; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qCaUOkG7EARkg206x3tNcDebPh1SxC4f2aIduAgX6kI=;
        b=ZmucwJMHxo8z46U6ABN0SWIO51kKddQlm6z45zka3RkWN1dnlVWv5vCNG1o79ABYOD
         cjxX1petiMvcOlPEz+lyPM1652GS7ebAeYcbzBF+A5WzBZCfmDYOWVlT2ZE15EUQVk2T
         BucxB3GGEHBmFbWO2ok3mtBoRJlNJ4o4NZGq72orEIUnnpKjyFDigTLB+aTqWB1e+Est
         1b4Y0ivv6ZWg381HWyR11p8f2d7PvOy8KXarj5+c9OHCGC0q934+t2wpTpyGfOqZBx/1
         6MibgmbOMeCM27m2g2dmMvf5J2KV61BY8JP4RhSimFDqlVGNvgPWniP6dxzWJ84C+dEs
         R0og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798252154; x=1798856954;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qCaUOkG7EARkg206x3tNcDebPh1SxC4f2aIduAgX6kI=;
        b=jVAuaQn/gQuhP6p4hyw+qmL91IomBPiEpMuRCRHRgmuumgCOWZ6bz56DcqcNRYxLko
         xiDb1OX1WW997QLaNnLPsQhaZywvyCI61LJBmwjBnaXfm70TjNx5AqZL+EJ0EggXL94X
         wWYoPNbBn2wT8qg4+vxqcgSDWytVkWOv9Spobn/QPNZNA9R0i9dh4UW8tS/UEuEHrOo7
         ipvvRZyVCL1+dhtSURVgJmGpS8mfH45IbNQsDz8ST6F1AV32OIOdf3911wC+ugiKPf2V
         OnUUrKiduVMrshl0gITQ1niSyD9ah3BLZPcrEpXR69ktiIgwVUqj67WVXc9AUWrnS96C
         8psw==
X-Forwarded-Encrypted: i=1; AL+hErEpqtAn/cwhJBEnqvQeIWszNb+1J/8a5ygu9UlFukAYjPvkD9v9/IiGQUXcGOV9y8muOWyXmLrsO+K9hw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEYKPBkl0Ala8g+eLA+hRi3duaMMeE94XtPVTUUOKugQFIzrIms
	oTZkbg5jsSQuD3MT4zidyiVUzdaC6D6KuRxKE0+YG2x9GVgJOxVI5EAp
X-Gm-Gg: AZFdTZc9g8/IAxesw/8ZewocEcuBlN+stMNi7z+rYgY5NR+Zb1U5LVXNpE0GL0/SM6O
	AiywdSghjGsJGHFYr/kfB+QK/kAyju26ibx7EpVyU2LVmWtQ5vHZWB+DXdGCHWyc7BcNXO2S1cu
	t+hnBl0XN2vg4gbnHPr/5aFphN51rmaAT73sDdsqQmZXuWpssKjZEi28r+qh/65xExn7MDWx04+
	MxxmWSChzxJsUYsylfexTglzJnavnu/n3gCrz/kfE8tbd7NOYQN/Y6e+eF0lsqkV0AwxuvDc/KS
	TSteWFPenlX8fe/8WNfoVOAkvk5BBkPNJT1w9OCn0bVF8CVMXcLGALBfrz0fCEGUe/naPkveiUW
	OYB90ohGQpeCNFMlWa00nhe8TAFIBWXpae0MmKWhjh3eA2UtXeEku3JVsFANwW/a+tICsOt6Msz
	wg22l+1ih5Pol5Tj7eFUofdxidn8bd5mypnD0A4/CiN7pSwnDSVhBWGuFNknmk/ygqWcjLxG4of
	qph0daHJwySIMLwra9fslswe976fhsqyeYBU0dp7mUiwUddnluIdYugzOuSTc6tujaIClY5pJc4
	49OuMB9PSvUUzXE1n94bpFCczbAxl6+2G887exofxJYxMYlglhsj2AwIyQRMZDVD/o/nHgweC+h
	KR1ExkHIx4Tk4nw==
X-Received: by 2002:a05:7300:434b:b0:387:717a:9086 with SMTP id 5a478bee46e88-38b277ec23emr18538453eec.21.1798252153619;
        Fri, 25 Dec 2026 18:29:13 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm768432eec.17.2026.12.25.18.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:29:13 -0800 (PST)
Date: Fri, 25 Dec 2026 18:29:12 -0800
Message-ID: <77ad1660f19497c79ed85a71baf08e6f@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Uwe Kleine-König <u.kleine-koenig@baylibre.com>,
	Oleh Kuzhylnyi <kuzhylol@gmail.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/5] Input: hynitron-cst816x: time out gesture key release
In-Reply-To: <d73d26d8c9d75fa230e3dd64058acb65f45da64d.1791233147.git.daniel@makrotopia.org>
References: <cover.1791233147.git.daniel@makrotopia.org> <d73d26d8c9d75fa230e3dd64058acb65f45da64d.1791233147.git.daniel@makrotopia.org>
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

On Mon, Oct 05, 2026 at 10:12:14PM +0100, Daniel Golle wrote:
> The controller reports a gesture code once and can then stay quiet
> until the next touch, which leaves the gesture key pressed for as long
> as the panel is left alone. Release the gesture keys 40 ms after the
> last report that carried a gesture code, so that the release comes
> from whichever happens first, the timeout or a report without a
> gesture code. The 40 ms matches TSC200X_PENUP_TIME_MS, chosen there
> for the same want of a lift event from the controller, and has to stay
> above the interval between consecutive reports of a held gesture.
>
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Does the controller actually emit repeated gesture reports while a long
press is held, or are all gestures one-shot events reported once?

If gestures are one-shot (which is what the cover letter and the trace
on v2 suggest), we do not need a timer or spinlock at all: you can
simply report the key press, call input_sync(), and immediately report
the key release and sync, similar to
drivers/input/touchscreen/iqs7211.c:iqs7211_report().

...
> +static void cst816x_release_timeout(struct timer_list *t)
> +{
> +	struct cst816x_priv *priv = timer_container_of(priv, t, release_timer);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&priv->lock, flags);
> +
> +	/* a re-arm while this waited for the lock supersedes the timeout */
> +	if (!timer_pending(&priv->release_timer) && cst816x_release_keys(priv))
> +		input_sync(priv->input);
> +
> +	spin_unlock_irqrestore(&priv->lock, flags);
> +}

If we do end up keeping the timer, please use
guard(spinlock_irqsave)(&priv->lock) here and in cst816x_irq_cb(). Also,
input_sync() already drops empty frames, so cst816x_release_keys() does
not need to return a bool.

Thanks.

-- 
Dmitry
