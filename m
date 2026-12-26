Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321287;
	b=HF6bNdRRHxrvTl+wKn9yRpd7mWTZ99/bxBMuYR9jQ9YVMrh0m+9FEeRmevvXiaGsZ9Gx
	 wPWv9gsSL5k19rdmFWTkOb9dQP1Ne5uhTq/6SIsugtah1H4XZPVXhdTbF66azmAfsQUk6
	 n1v/K4p8fSw2b81OHHeIfBsbKoSCzoRa9p1TW6HnL+OROQwih20V/A/kiHr8PRQNzuOWU
	 W1s6vGhMUgSqt1RJZ28UYls+niFYV1PoLm5zw7wDP3fZ52KwwfvreYw1C0MpdNLsT4r30
	 CIQzvvIgnP1CECaxUzqWlxL7F/i3TGA5fOQjFcXXYi/7E9Qb73RgpIN390ObKPYi/+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=dzDU0PJ3ttaQAWZk0y4qR9f/26PDUq5Nshv2yFLOK2U=;
	b=etG9YX2rGiD7/z+U5ak8+OtOaQECCma24siaOM0S/N+bGW2K2ndmuax/GX74OBsXYS49
	 4oL15igEh0mhVy0BeqVV3hBcgmc/Z83MFN6ZiZg+cLRG/0p8EbckkEUNNgG3/jXOZgCDt
	 roV8si/DTdao8RcpzLKgJrmYfy6bxN2nNhHWjD1hBxsfA+jS6NKZCMZyzpa7ceMM5cLJV
	 caos8+nnJPuAmJESzopE83vVGn6kbtpMUbNMFOqHYp8Lbs/E4XvTo/up+2omZUMq5qTQS
	 a7jyVrrPI6q6pt1XEWsVoU9GN5upp3+IfQr5Ts5VQ5NF9Bi1tgsf/va+9SubGjPh3Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFIYpmrZ;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E7E606A31F
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 21:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFIYpmrZ
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38d1f92f073so1613775eec.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 13:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321286; x=1798926086; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dzDU0PJ3ttaQAWZk0y4qR9f/26PDUq5Nshv2yFLOK2U=;
        b=LFIYpmrZcn/laPrsirGBlL0wDk06oqDQwzO8h3rFx2aB0SgZSah23EJ+NSzwlTt/06
         Gl4pvAt+EEFci+NBMmRdpH0azUBxmWHV8Ycmgd/2h9K10AC3NgKSNGlmNdNE0EEoMdd3
         vOCsCR30xAA7XhSWZ5NUXPEu7AM6JkMvuS2Z7niuSSW7HeJ+IIclEFG6nOy8XKpxQDL9
         wpg3x3AOmbDSfhSFErSjys9JTY1xPgAA1pSmTSN2kVP6oXipWBcLi0iA4vwCBzOWOomU
         n/PxNAopynQlXw8PIj5jDGTFBU1clnBauEcKpVY7PD+m10W8IyOKX4+/3Q/lFo2OeYl1
         nqyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321286; x=1798926086;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dzDU0PJ3ttaQAWZk0y4qR9f/26PDUq5Nshv2yFLOK2U=;
        b=byQeeyTXgxvBVqrKzCxLIOf3FB4IncVUa/4+/LHhNkt6KNj+6k2eWc2JMMXyM+gcv0
         g5GKmBKD7FAynIG1Q/S/dbIoPkODKQt6bZbqgF3RIqNon+OOnxiC8+yM3+vPsiZU/nr1
         fzdCPqpCr5p+ZdEj22Y6J9C5UUr/8/5jAUgaFKXI540nqZCkDna1EKTL9GGkHssm2190
         rnSVInJsj4ts3ilZ5aS1IVMk25JdmxdfOd1OkCCRWAxLaa5jl2+7zOD9eMMVd5/lozj7
         UrVBq2F46rT+Z0YcpCG8uh0GBt22qFK9Eab/FCwe/7nriQYwIyLN/VLRsbBEQath4kWS
         dt+Q==
X-Gm-Message-State: AB4q+uG3dMr8lUH8niP/d3+sWY794219ziV7aeufdB5UH4EjBttVSdx7
	X+w9Rpv1ZhZOonCSfyWvcw82dbv518uK1LnfxCn0MUMBAEyWqiNZnHs2
X-Gm-Gg: AZFdTZeylleFlIIzHl3hIHqVHRpgZ68R25VOhyrXgO1ltdy8EwJ8a3UVqoyBrGVpZH5
	f3/vcW2Z5bqJmXuXpUH7rEGBTLz31zkIt1xaQ9+ZajrW7FbJVLPgZVeoPRq0Dk7kusmhzQWf1GM
	Wu3pwqgslputVWyaoE8jorkbtD1Vjj/UJ036tsfGCSkv0Xz9evM0iawLk80xeR2dP/C3OBrJ7Lg
	heEzuZuV33LP8C/gsVjLwkNHaUU1W/ZDlddZtpQsRwuYoj5r/IdSgwG2HMLcoOuLG//268X39IA
	Ttdz+FBj+IDdU6Dzu4NMSawg4vEYamWu1leQ5XZJTHBhNiVXzGH5cVTtsRcOk/w0V9CW7d8NiM3
	JmstwJRubAdQNoaj8niRR3lzdfXxyOhCAQNwtpioboAdiy06xCcPnvGDk4dB+m+KuZyOtBa8AHv
	XSCZoW1pIWxDw8MthmcPNm3Yc30VHE3FHy/S4wvn+NCSzTpbLwFk7dSbwQRR6Ay+1OTJib/bT1M
	xSwZegPJ9oBTLENAEkcRpj85T2lm77HGr6gueGyGj2LfdajYlbNPX2vJof11gZ/FAPsF27Xj9QR
	1i8t14Qm2CuwIJtC1NuPno5oyJP/Q1tm1vv4A5HEz4ibR8drs0svefwGxIcfjYruhXcahYN3pKD
	p4gdBLMSmwDPSFw==
X-Received: by 2002:a05:7300:115f:20b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38ad4a4aeedmr16966929eec.5.1798321286134;
        Sat, 26 Dec 2026 13:41:26 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm27288049eec.2.2026.12.26.13.41.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:41:25 -0800 (PST)
Date: Sat, 26 Dec 2026 13:41:25 -0800
Message-ID: <87a186e741e1adbde8fcb54a4838fdc1@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH v2] Input: max8997-haptic: cancel work before releasing resources
In-Reply-To: <20261213141840.3543679-1-haojiang@stu.pku.edu.cn>
References: <20261212093039.2754117-1-haojiang@stu.pku.edu.cn> <20261213141840.3543679-1-haojiang@stu.pku.edu.cn>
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

Hi Hao,

On Sun, Dec 13, 2026 at 10:18:39PM +0800, Hao Jiang wrote:
> max8997_haptic_remove() unregisters the input device, puts the regulator and
> frees the chip without cancelling chip->work first.  chip->work is normally
> cancelled by max8997_haptic_close(), which the input core calls when the last
> user closes the device.  If the input device was inhibited before the platform
> device is unbound, input_close_device() skips dev->close() entirely, so that
> cancel_work_sync() never runs.  A work item queued earlier by the ff-memless
> timer can still be running inside max8997_write_reg() when the chip and the
> regulator reference are released; when it resumes, it calls
> max8997_haptic_enable() and uses the freed regulator, which is a
> use-after-free.
>
> The report below was captured on 7.4-rc6 with a synthetic MAX8997 MFD device
> model.  debugobjects reports that the work_struct was freed while active, and
> the KASAN stack names max8997_haptic_play_effect_work as the user of the freed
> regulator and max8997_haptic_remove() as the free path.
>
> Call cancel_work_sync(&chip->work) after input_unregister_device() and before
> regulator_put() and kfree(chip).  input_unregister_device() removes the only
> source of new work items: evdev_cleanup() flushes the force-feedback effects
> through input_flush_device(), and input_ff_destroy() shuts the ff-memless
> timer down synchronously, so the cancel only has to wait for work queued
> before the unregistration.  The call cannot deadlock: the remove path does
> not hold chip->mutex, and the work item never re-queues itself.  On the
> normal close path the extra cancel is a no-op.
>
> The same path also leaves the regulator enabled, and the PWM running in
> external mode: max8997_haptic_close() is the only caller of
> max8997_haptic_disable(), so when close() is skipped the enable count taken
> by the work item above is never dropped and regulator_put() triggers the
> regulator core's WARN_ON(regulator->enable_count).  Disable the chip after
> cancelling the work, before the regulator and the PWM are released.
> max8997_haptic_disable() checks chip->enabled first and is therefore
> idempotent; on the normal close path it is a no-op.
>
> Fixes: 104594b01ce7 ("Input: add driver support for MAX8997-haptic")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>

As Sashiko pointed out, this belongs in the input core and ff-memless
instead of a workaround in max8997_haptic_remove().

input_inhibit_device() does call dev->close(), so max8997_haptic_close()
already runs on inhibit. The real fix is to stop active force-feedback
effects and ml->timer in input_inhibit_device() before calling
dev->close(), and skip ff->playback() in erase_effect() when
!dev->ready. That keeps inhibited devices from being re-enabled by
ml_effect_timer() and covers all ff-memless drivers, not just
max8997-haptic.

I am already looking into fixing this in the input core and ff-memless,
so I will handle it there.

Thanks.

-- 
Dmitry
