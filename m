Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797742669;
	b=CuRiP3oXvMzQ+htNWLVwJrhiggxiHjJ+dgOvn60Lt+QaG2wdClQfVgobDZraXxAvZ+W7
	 rKsAsOdkyUYOh9NlRNDwMF69H2PMWkrNHJotoMb+xilp/CSYdALAs6vfB4c+oJx57Koxg
	 q7zST/toFhyjmgAfErHhXKv7St6oQ04HDAjhxCHf3G0VMnYQ65JGkJeCYRcQb4ptzTehR
	 dzn6g3P/iVBq4say1Y4RSBy3HCCRsvXDhnnpgQMuWvtl3uAVIZiYrTHTaNALKz9YcYB6I
	 X9x6amJ8/8Jn+WO64e7jgw7YfeffTogdrQXC7YJs7mKq0e8JeWMSA7Fo1SM4uzri9qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=atkovHoH+jtOlYkjtzVbycfEYsScQOMAeE0oTGQjYKA=;
	b=IRqfCKLvFqArgHgjkiNU6wvYSu96xb55L3RQZk/H88lafnlDq+k84ZyBEM1nBk+/o2sh
	 1yZIfXSDwcKfgwmy+hPESxFHITVi8q6Au86yi3xbnRkEnwwPhw1GjQc2P/Ye0kXt7SNUA
	 hIhoBIPwTn/uBKdqjtnTicbTp1k/9oE4hhEKSNCqWqFa9HPBtJypVgI5nn0BE9KnVu8lo
	 UOJU6ucUWA3nAdOQF4XnJQP+bvgvXxv7NjHPEdw7eF4kNcj8B4qXWVxBapAc4JDae94FX
	 UuPNjf4ah/a5s8LCbXtFjiqp++PLrbFgq1Ulc5BGfPpy/pfYFJpGof5EBjVFVxDs/fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQBC5o6M;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 867C6606A31A
	for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 04:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 867C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQBC5o6M
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a456f1491so9974531eec.1
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 20:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797742667; x=1798347467; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=atkovHoH+jtOlYkjtzVbycfEYsScQOMAeE0oTGQjYKA=;
        b=IQBC5o6M6jqV6TZsmDRu1RcFlpsQZRBYsN3na3ixij3RODJ3bM/syKDDCurNp+zlS5
         QgiwWULpj8lZpLNk25twoOI89p9SGhegZTgscyN/54JI7S7R5PHInxHn96acdE2704et
         64mCFeC2c1PV8fMbQ2ZogQyDM/4zWTPcd7Mdaq62vd5iT/rXa8Uj7HRDgHCypBo1iiQh
         j2szm8zA7LNGpG1Sn2YzN36RZO1j3sV8sxpJB2Sopz80Op3o4iH+3XQz8Grzsdhu9MjB
         F2CLM+H5i71lWw/99bhRqOLo/Ar+pcY9bf+r/k9rh8HwPoSg/g/xYzbSWM8+WCDUnEfx
         25yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797742667; x=1798347467;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=atkovHoH+jtOlYkjtzVbycfEYsScQOMAeE0oTGQjYKA=;
        b=jHG6DiCpHFVOb8Exc/LrL8qrmg9JxqNEG0kCU592q9wUNUNdJsJlzIrZcr21sLnJma
         Swk2gkMCPT8OHCOlxKrHx9ebm0cLQj0/jpxjGgTOxIRpejZ0xdfhB2p91KWN9MNzvfId
         oq8swsxAea3hRYyUQYfloycCgtV3G3FXo7arFbGny1QeLIIsHg2dUJb45zj0YVQuP8Gz
         E0e2ENi6xcjY/IZRhaiUQVQTCzqEoyyHiTbdRQlPt5ArP3rK6As2FBVzJuT5+7j56urV
         3Ngh1moCDKZRym20NPph8RYTGTrfb9mZ9Ef61z15qGd8H/GFN9XP2szBZh6z8adv0y4T
         Ur5Q==
X-Forwarded-Encrypted: i=1; AL+hErHWBCkZrAnLJc/jvFPQHsCtu2OW3aRisIRmmFwwYm9MYWLuyAcu29WnSAM95LlzIHnEHofY3Lz65uGwdw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXKUmAaWDfIjnKFj8BG54gkKtHYTxQRdc5RyTA9XZrObQFWtVe
	UmPicZKBtRbgpDlJV3/+BQs/UTLHWahXFvwU2ne3QziIGvWglV/PO3L5
X-Gm-Gg: AZFdTZdRzPJblQV7Odxb4rWgtfi11gpLSK5J7oqS/dmE1px5ozNyC5igWGkOl7t2XRl
	BGzx67sux1HgEdywCGz7IAeNlNXS1q76wBXWrVbRXFWj/TShEGttuU65U7PPHbBRncV0vBjbFNX
	8LRS9XF36WmyeijSzvPX/ltjBwA+SNb486yKkq7ax00suodUghnqfK9yIuc7/00aZ4ghf9lUqxw
	CRXl8ogioLZNOf2AiUFxoirmbcFWENYmKkLL4TLLPUlmZWrPJMDO8rZtdQqBvkTRih3Xd7MGd4Y
	1f7aJdLhzUlczcUN52tj6aN3d9coVHyDIIEfq3msNOpJm+ahkgBKCkXgVzJR6CIJIv21OEhDy07
	bJJ6aXnB1z07bkwTDs0B6VMTZmFeRuNCvU/FiGUdOEgZBP0at1QfhxZLTdORbTMdaexx4OEJLvO
	TfRf8CQtAyL4Bgh8G/NOddFJHUJ7eAKJ2FT7JhZ7HB0VWI4nY2rgZDRd85JRtMnjcqxVxe03u0F
	jb3KjDBQFirwkRUPR1r4fXrflRgE4TSvNX9NBiOihyB9SrQChxk8qYJAPtQbLsDO24YdOX/Zr01
	qCs8FoGS8IwOXFNh0kOI6LB5Qr4YLlRtZ0AwBZxuTyDZS/MOi7a/UpDgY6Wxgf3IboQU2XIz3wQ
	B6dMzbL69Fqb154eFmoVc5OYFhxY+364AiCPm+w==
X-Received: by 2002:a05:7300:3b1f:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38a9a0878e0mr5264641eec.21.1797742667487;
        Sat, 19 Dec 2026 20:57:47 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6d70:29a5:31e2:f246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm11928087eec.29.2026.12.19.20.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:57:47 -0800 (PST)
Date: Sat, 19 Dec 2026 20:57:44 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Support Opensource <support.opensource@diasemi.com>, 
	Adam Thomson <Adam.Thomson.Opensource@diasemi.com>, Andrew Morton <akpm@linux-foundation.org>, 
	"open list:INPUT (KEYBOARD, MOUSE, JOYSTICK, TOUCHSCREEN)..." <linux-input@vger.kernel.org>
Subject: Re: [PATCH] Input: da9055_onkey - free the right IRQ on remove
Message-ID: <aydgD5v-u5Vjw14B@google.com>
References: <20261218095211.58689-1-fourier.thomas@gmail.com>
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
In-Reply-To: <20261218095211.58689-1-fourier.thomas@gmail.com>

Hi Thomas,

On Fri, Dec 18, 2026 at 10:52:09AM +0100, Thomas Fourier wrote:
> The probe function requests the IRQ returned by
> platform_get_irq_byname(), but da9055_onkey_remove() still passes it to
> regmap_irq_get_virq(). This reads out of the bounds of the regmap IRQ
> table and the handler is not freed. The data used by the IRQ handler
> is freed leading to a possible use after free in da9055_onkey_irq().
> 
> Drop the remaining call to regmap_irq_get_virq().
> 
> Fixes: 06491e84f0f9 ("Input: da9055_onkey - remove use of regmap_irq_get_virq()")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
> ---
>  drivers/input/misc/da9055_onkey.c | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/drivers/input/misc/da9055_onkey.c b/drivers/input/misc/da9055_onkey.c
> index e2cc101e4c12..66fec5183d9b 100644
> --- a/drivers/input/misc/da9055_onkey.c
> +++ b/drivers/input/misc/da9055_onkey.c
> @@ -137,7 +137,6 @@ static void da9055_onkey_remove(struct platform_device *pdev)
>  	struct da9055_onkey *onkey = platform_get_drvdata(pdev);
>  	int irq = platform_get_irq_byname(pdev, "ONKEY");
>  
> -	irq = regmap_irq_get_virq(onkey->da9055->irq_data, irq);
>  	free_irq(irq, onkey);
>  	cancel_delayed_work_sync(&onkey->work);
>  	input_unregister_device(onkey->input);

The driver has been converted to devm so this is no longer an issue. I
do not think anyone unloads this driver for this to be an issue that
warrants stable backport.

Thanks.

-- 
Dmitry
