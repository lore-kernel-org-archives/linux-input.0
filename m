Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797744080;
	b=zukaINST5ghxaxMQydnsIq+a3NCR703BFJFO5WMkPeYCmCT1igc85lVTMWLmrNRkSSP4
	 RAgng+ADrUndLhqTQRqtibrUZ3bWZjt0yyGwFvD07gcWmOylYTJWfry0hwKCCUcOaqedI
	 pZGZP/b9aZQ6blxsmJ9N3b9SEFrkCQjtHngb1VrKXPe73QIlyk84ArCaL83Ftxc+pjMDV
	 tntGIY1gUcCtb+fYnQpQJwWCD/pcV0hhv6lMnQOKrQheH4PRVCpHnk/MUKxVlBokUwSh0
	 JhSh3OHlWwocmPAyf5cGqhA1ruySVsvvsX8ei7aGOIU8ivH3G3MRCC1YhUUOGlun7zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797744080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RWAg1rumZxCiLOWA9liqnprdHtsMZnqU8oGhxP9grfE=;
	b=tvGUhjq4NO0eDC7BLuF4nkKC3IM/96dENZPr0k1h7ZjYE3FD9Vp3uTU825w/GlxQt2eS
	 G9TJ407XclPfoEyIzNK4MDRJaxt7wgx/+o8X2qs485wMEaFEjNrngoSgp0PNi2G0HFlwg
	 KBftf0LIy5A7SFctMYuOoLW7pC16dZzMGRPttYV45U22w0Dt5bmN/5+wwEHJ5rqskyGRW
	 HGWmtQ4Rk98A4qkg+JSPVhKjB0L17B9esRd2HFptx2W5aEuA4wAi5TrMY+KrhFtN5l7K+
	 VIA4tn8hFCj03rghiapxavYvgCJaLt2DkeTnO0pK+vomJIfG+2T2xd8yyF5qk4BNw2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbX7aRxB;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A289F606A325
	for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 05:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A289F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbX7aRxB
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5807573eec.0
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 21:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797744079; x=1798348879; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RWAg1rumZxCiLOWA9liqnprdHtsMZnqU8oGhxP9grfE=;
        b=MbX7aRxBUQGTk+IyxXL2+z694pulMY0e83iw+AwDVBE+8Lfx4c6H3LaQaDo0d3YU+X
         uJXWCHepiz8l5FuxGmok5PE/lbJHFe69HFG9gs5vZRDvCfg77czD5vyIrOK8OrLCZMQT
         fhqOpNs50wy8f0x1MXP6UzK4Cs+frcqEIN64PdtgtZRniEzHEHZ015YBM1ecaeVRQU12
         WDdMM0UT4WKMoYkY76zv7LlYmrVt85HvsOWIxmI8APYxO//ratwVCcOcSmC6UkbzYVNN
         JHSBuWNlzc2z7EAcowom+7kt/aQ2iwkyvZgIjYT9dsaVSHYvcEAMVQT6uGK0uTUq7U5R
         VQ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797744079; x=1798348879;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RWAg1rumZxCiLOWA9liqnprdHtsMZnqU8oGhxP9grfE=;
        b=gwk+rnr6MIyCA5pBvm07Bvt/Al8atKLgOpgRIFcsemJx8z6bgZUywQemtWrP7gHvD1
         dhB7EOOlnXcBkUZFMM6Mkd1hqiE5aSV50s5hlzW6rfX9gaO21+ezg5jWI2AC+UbFyCMo
         hK/Y2Sudm2iyePkzA3A+UGdKhyJ9RebLI9se5Ucp4ar/ApXGDnmlydxG1nKLgz7sl6VU
         s2dT9shILQIgt1btzMm+gANAopaFs4w2rPJG3vwwtM2XptY+PiRWogI/o05xGjqA0wK+
         7pFRKGOh8wZ/pn4OyAxNzfXD4lL9DvOC7BKnSmpzMo2uz4ZuAV+xiCH5kMBB/uJppUFI
         JUKA==
X-Forwarded-Encrypted: i=1; AL+hErEVqpNWAXzpe/Nh8YkZbaLnYg5a289sBApcNHHuJGwhX17dkycBj9z6MohPFADtGen80KMd+1EUwA1EcA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzVZ6by2JdeWVVv9S2Xqz/gwqs05wRgyHOZ//a33gZ7aOxYxfV
	Lp4HDvgK83J5orAwwPqJUDu8gKZc4TddFoittUOdrJGQgBUcnlQSiW3b
X-Gm-Gg: AZFdTZdUmKtZlsuMrU4B9KVTPHZ5VDw92dExNXgHi6vsA9JP3gT3tOcTkWaaKaZWzWT
	M1/mcgmuapPehKqtHnFhKFMdhxGxKDPYBO2ykaDZrzbEuTKyYW+18L0EP5kvYHvBnlLe/fTFrvC
	eicE9+pIfEKqmAwWpfcj5x5PqFeltyvR2iOT0LR/LHnXxMV2CE9ArjEXzNv6Klbc9JbuLVpoIeD
	iJ1+C/SPmrl2R7VLBlSN564XLASWc6V34Y1bgB1czA96rFXYHV9AoitixIhlO+QTfXxZcYbrf/m
	W+0RFCd13Q9CpypPPL3Kuol21p3sziB7aZW7E35BbyE9wpxdY1IG60yC+QYiO+AuVzT/VQ3EALj
	/waTJ5dlTW2wse9uZCO4T4hXnDSZCzkCVlxstG4iPr4Gj6rk6PuixeNbsVktgZ9oEQf1uz5MaNG
	oaNu5ZCzM6J7DU4+XL/7WJhS5zC73gyx3Wt7NMskx/vsOkq1YPglZF24yvbL2x9nE1K6i1E5Vmo
	z1quv1FysrnsQrMmnoL5Gn3ngit/8Z/M4SfEJ53A33nXb42KIfNpw9LBI2cjOiTDIMWxKIvhE4z
	MyMToL4cocVD1kQ7xzEmHk9N8rluMYjVwOEmZwOqaDpJK9RMBCeuCYwRMyiyNm9VZTwDB18SDZ/
	0s8BDUU042IGtqxue
X-Received: by 2002:a05:701a:cb8b:20b0:144:fdf0:9d91 with SMTP id a92af1059eb24-1c1c351c41dmr3093352c88.24.1797744078561;
        Sat, 19 Dec 2026 21:21:18 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6d70:29a5:31e2:f246])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm12278861c88.7.2026.12.19.21.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:21:18 -0800 (PST)
Date: Sat, 19 Dec 2026 21:21:15 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Gabor Juhos <j4g8y7@gmail.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Linus Walleij <linusw@kernel.org>, Imre Kaloz <kaloz@kernel.org>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] Input: rb532_button: don't configure GPIO direction
 during probe
Message-ID: <aydluwGF0qCIqJ4S@google.com>
References: <20261219-rb532-button-use-gpio-as-is-v1-1-3fa0c11daa84@gmail.com>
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
In-Reply-To: <20261219-rb532-button-use-gpio-as-is-v1-1-3fa0c11daa84@gmail.com>

On Sat, Dec 19, 2026 at 11:12:42AM +0100, Gabor Juhos wrote:
> Since commit 42671e9c1e40 ("MIPS/input: Move RB532 button to GPIO
> descriptors"), console input does not work on the RB532 board. The
> GPIO line used by the button is shared with the UART RX signal,
> however the devm_gpiod_get() call added by the commit uses the
> GPIOD_IN flag which in turn reconfigures the function of the pin
> from UART0_SIN to GPIO and this disconnects the RX signal from the
> UART.
> 
> Use the GPIOD_ASIS flag instead of GPIOD_IN to avoid changing the
> direction of the GPIO line during probe. This restores the previous
> behaviour such as input is working on the serial console, and the
> button still can generate input events.
> 
> Fixes: 42671e9c1e40 ("MIPS/input: Move RB532 button to GPIO descriptors")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>

Applied, thank you.

-- 
Dmitry
