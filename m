Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404976;
	b=FBE9Cid+9l0HIRJ9cT6veN4fV0IS+qe7+wRCwFB7oDB1Oxn/jLENmT9B8t6A808GiwN2
	 Bu2HjQiZwLXTzW8pVkA2lVaH2kV/kbsx1HMON0Yz37u7zWfLKHyazqXloMC7FlFYFAS0M
	 DD7Lh6tSPmGHv61Dikl0L4UgiGwJdUBZZSTLsiFh2kIapStCeFZ8FEsCnaf+NAnPAWESW
	 jPCGXvqmGOcih15H/bGnhTCvkRlpvta6w+TuyqMHIjM6gGjcWDdycr1+mQKc6jDEq2bjR
	 EhSDO1psSdPdUMuGKXnQPBq5Kc2X81S/n/J8R+qtfKJKNOiDvQFFZOS9Rlb/Hs9hc/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=03mReN5gtu7p7ZpVdFhnjpFC/Cz0ZfGvKq1ooGkcL+0=;
	b=WdIrSk0BJ9G4EknGGkDvpL6pJLi07c2hejpyUXInEs42rls7aDU05fhESK7v7Q3BnftE
	 eqDF25leGqqfg3RqTehe4CKLnB8dnKZl4JHMAOq8/AusEM2YhD+ORZBUwDA93kFxZnRZ4
	 hjfLdMFZAjRqsos3tb5jOxlvuhGGlvSkvobY9PMAYE8qheOlI7GVH1CTyU18Yd34Qx42f
	 wl7yxx/pKhH1qFClLdgYGeEhZs6y3mGkqHwPH9PBDzCINmOtIc0o57qYOnisJVu/oZfSv
	 77xt03Ob66aGP2s+9oDIYXVuc00UZEzNPDogazqWBcG5BuUHK4gBp930ef95uvIDPYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+4kwZtX;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7BC4D606A31F
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 20:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC4D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E+4kwZtX
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1d6231bbce7so2705694c88.0
        for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 12:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798404976; x=1799009776; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=03mReN5gtu7p7ZpVdFhnjpFC/Cz0ZfGvKq1ooGkcL+0=;
        b=E+4kwZtXaTf7x9XJohPMsf0DUxWE0vgjs7CPrQwoiZFcYmT86Rf94cKQGJXBlFdjVv
         CQ4CGZqT8IVPoqL8jaN+hSxe+NNFvIxt2JFhNkqbBvRd4u3S0/n7i3ljYPZnho/Ctw1R
         DhFb4o+vqGaJMB87aZcbev+aosjPSq9n4XbZsNKhZotS2Y8BP+zG7SpwQ2IiENxvtWYl
         t7YFKB/DK4pthGQWVVbCgb9wzdT0JMXFHurSTZwYP+YXMNHJdGvYJNXYihlP5VSAxfUi
         KtLMqAKLNi5bbQqlUJursGSsx2Je8gb/U2ErcNw7GLMFk7qVRW2g8qROkZ/CXFlOtgAa
         +0aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798404976; x=1799009776;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=03mReN5gtu7p7ZpVdFhnjpFC/Cz0ZfGvKq1ooGkcL+0=;
        b=HE+r3jL8GRKyZrM1bw1ugAwFKt8Qwlpl5ykwaTUDn3Le7dMERjt9u1P5bueydPNhJg
         4B+QEPPW0EUjcdtFr9R1J0zLLo/Z5AUmknKRiqEJIIjGIJI2c3xV2/TCY15oHilyatPn
         0WnlCHnrLR2A86JU0xh9n1CvdHNunWD3aX0aG4zlMZgmPS6B7Y6RzS916lVtTB9msQfg
         qNjWM1UN63AXlFZ/zF2ona17OMVcf5rL8WrUX9m+rcGNeYwxiaA/9p6eSsRoqz2my0ls
         kzL5QbbIoCiNvErB//nI0OE7VOW4IxlCj3gBWC1ZrqQNznRI2Z+XsidvWS7s3kds624A
         AvYg==
X-Gm-Message-State: AB4q+uEPA6UnAyjb6KCRs4JA1dCNhM7RnGE9Fb3H82Y9ZQqfjPeoHcJF
	pDdVnb7GZbXE6fCr7j5ChrJtQLRuEeyrFZ5aivRAPW+r2EZyOLO6JSF/
X-Gm-Gg: AZFdTZfSGrJrc3jPmiW/3g+03o+x96lLrNV3HhM5V1++bRmcCwdx74z6gg5xn+9cH8E
	tCMWMn7DyCvaO25vccpwbWFU94Tg/XVcCyJIPGisO/YAa/bw77EwxTmTp70nIZW60I5bYppySoB
	1CbmaHwJBV2gfBTvdyQOTsxGkugCO/nPImrULZmNzJfDcnIYsYcfBQ5rQ4Jol+AFdQVQtGIC0vX
	Wbaga/Mv6iHEqHwjLvAkm9+LfsM+ZByGDGYhEKH5k0l6YIrxUr4TIjq7DWKz10lRs4rDU6Gak0c
	yhMZnhu6ed86m6knb8GfmTqdTuNnoKZdQTptSthRo83L+2JmfBJ4QNcsC3STOql7wBamNOzLz+S
	h8eSmgwzgwB5uGhzu4pk6LBZW/MuD52FltERs9uLcnz3GUNruNU8ZFYDP0tk5Ks6A3YPj+KluQJ
	+eYRhtNRRRKDHWayDPbCKm+cr1IrsUyFrZx2aZDbuahVjSdBxlrLJ4HVXxBiBFJY/qIptebm2uf
	cSZUy9+5n4tP8ruoKPjudgrOIc5h4seih4UGCw0b/4pEt2RHlePmIJEY9kYC3F0Z7W18J1JzHl+
	nSYRjG9InZTCK7x+H2TDKstz4WunbR1UpVkXpFW/x9PCzPue9OBD0eDSlXyjFKJn73fnAz2EL1g
	VV06anNXcGh5cPhE=
X-Received: by 2002:a05:7022:b14a:10b0:1c2:a14d:7ebc with SMTP id a92af1059eb24-1c9b893ff26mr16601209c88.21.1798404975608;
        Sun, 27 Dec 2026 12:56:15 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm80803231c88.0.2026.12.27.12.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:56:15 -0800 (PST)
Date: Sun, 27 Dec 2026 12:56:14 -0800
Message-ID: <2a121a9e37b02e000155c68a5337a1f0@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: 陈震奥 <huocaijiasuo@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: hideep - make version and product_id attributes read-only
In-Reply-To: <CABY3jGavztU-4+p+dnWLtQiYC84HgP28uVC8aLineh=QRyz=ww@mail.gmail.com>
References: <CABY3jGavztU-4+p+dnWLtQiYC84HgP28uVC8aLineh=QRyz=ww@mail.gmail.com>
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

Hi Zhenao,

On Sun, Dec 27, 2026 at 04:13:50PM +0800, 陈震奥 wrote:
> The version and product_id sysfs attributes only provide a show
> callback, but they are declared with mode 0664, so they appear
> writable even though there is no store callback behind them.
>
> Declare them with mode 0444 to match their read-only nature.
>
> Signed-off-by: Zhenao Chen <huocaijiasuo@gmail.com>
> ---
> -static DEVICE_ATTR(version, 0664, hideep_fw_version_show, NULL);
> -static DEVICE_ATTR(product_id, 0664, hideep_product_id_show, NULL);
> +static DEVICE_ATTR(version, 0444, hideep_fw_version_show, NULL);
> +static DEVICE_ATTR(product_id, 0444, hideep_product_id_show, NULL);
>  static DEVICE_ATTR(update_fw, 0664, NULL, hideep_update_fw);

Could you please change update_fw to 0200 as well? It has no show
callback and should not be group-writable.

Also, this email was line-wrapped with tabs turned into spaces, and it
did not make it to linux-input@vger.kernel.org (vger drops HTML mail).
Please resend v2 in plain text with "git send-email" and make sure the
From: header matches your Signed-off-by: name.

Thanks.

-- 
Dmitry
