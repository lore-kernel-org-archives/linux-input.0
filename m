Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798870460;
	b=SWirv2VrCYAhraRuDunH5ckRxmqWMEJNN9QRAw+hIxQpeHRyoPwk9IMs3q4IwsdMp6/K
	 cDcMqgk7nUp6M4wdoVJ9fcoqTQRB5cOFG7GndqbUENgNmjh1D6PbwScPkoPHe4rUKQRbE
	 zZE8/JVY7X4Hu6uvrVVuBBA4gpTkIl7xkQRfIKpQ55Uw09vHrA5vBAdUmZXkdqhO7RKjJ
	 Tn9B/y/Uqrii4CKxir7GpFPD27HHt+zoqdomiEPO7bpJEIzVILDtAG+x8ZUOzz8a4SKHo
	 0HuT9EO7wv5lMOvmTDiDI9WBYm1J7XLPMVTkQhMNJjm57ZYPPf2CTUapvvJRgE7uGVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=orSTqgTZnVVknmcYmSeHlr6YbMww7QIdf2RmtGHnkFw=;
	b=U7bqbEWT6JT7dq5NY2rXGrl+6bI6kDKhbDm84fCndPqogyVRwGEsfUMud6JH918Xamw7
	 WPavE2OEQJM3P+x5hRtjijndLZrbbUQBu7PU++QVxGH87sYT4739N9EAkwCEc+nDmaVQG
	 h7SdmpmHlSn2h0/tnWGA7Hvg+UUPUgFyo3ksuRXrl5+7pX+SlCXNm3JkafOYpRlNOOsKX
	 weIyfqvTehbWRi8n7/feOXPtw8V1g2JZycecUQZVHcDpaBtIBHsKUuhX1WKodTrDEMv7x
	 mg55I0VAcYLu3mkor+gc0hTlEM25z/URbKb9jM17H5y4mNMAe/AneMOnLL8vB1rNPxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pI42xU81;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 422E9606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 06:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 422E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pI42xU81
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa42d64daso15549923eec.0
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 22:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870459; x=1799475259; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=orSTqgTZnVVknmcYmSeHlr6YbMww7QIdf2RmtGHnkFw=;
        b=pI42xU81q4LHFKTaEIXtmIAn0WC82bZE9oRHBMHnPuwPTchpSXSsfLTyJSaerYeTwW
         YdJTiMZwULbLq22dVRCDvpwTiT0GddvixvbvEBjbEpqNXUzbKPAtF85OBNerrOSMj9BY
         YYLi7ljvUgkgG96vGCIH+H1QZPnn902GgX9EQy7dTmlnjtkBhp27vbHBfcOYVPHhLseR
         eDqIR3AaBC7Y/YFWd1YzfHi+XiJ3yuPxp3BJGUNOb+KQko51EN5j03Tkrs3wV/RNAamV
         5sWkCkUPYTr67iR/VMk27h3m429XExaVEhCMz4q7Mx5ZY5t/Z9Bi7y7s1PwHU4tfOND6
         L89A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870459; x=1799475259;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=orSTqgTZnVVknmcYmSeHlr6YbMww7QIdf2RmtGHnkFw=;
        b=qPazKKvAQWU1xLokuKiU6NDmknFZy/7Jh6QNZzhZ6zobDrCB04RjnHUFrnpTgkrIkb
         mKnDRww+OXPkAZoKsF5DHrl8eJsBQ/XVh28hb8pDq4aPAZkI4PWPoApePXG1gBPC3Fnm
         JxPnXcUOCpwItnb0mtEvi+MLM5gMWfh/Wgu1rDgd6f8KeS1J/vVfX1b8v7+WYT3CU9Gm
         phsM3ME4bN5cQB/78S+E8Dq6igLk4BgQPwh62q5oex8Ycap2h1f+lcUnJNZi7O+3C6WH
         znkExHE3kvJMwDfBMh6qBc1mVT3sWK9kFkTh1/wCdwhoDL2F1M1S0OU4BTJifHNDxRkH
         qSjQ==
X-Gm-Message-State: AB4q+uFjfNZdYbhHauokew2Xcg8By+Q9HyX42l7zwVsU/9GQF11SOjXG
	wZ9S+qgUUuevK1Ww9xmoSLDGfj9gdaftCJP4Pu1nHGEQIwPSFo9NXgatXKWFyw==
X-Gm-Gg: AZFdTZdm058zcPnLpgXVw+9RZpgxuOllRHG4UckPH/hJOgZ0jwAbEeC+rmANZlmVh0x
	p3i3++Wxm5ycowljBCVHA3TjIza7/tLBtnrcliCnEcnGKC1HUnOqVGEGH6eifBRPmXB30QGepKA
	DVSMlJ2B9/Xui5X3jCtwReJRZUjH2PUhRFsg2Jc00589Jh6wNCGiy3n9NNxCIEy9fHVJjGtbm9a
	pOgliB6x4jIuULV2WrnBc0s7GkT4VSbWA3H1H48KnvKQfnakU5ZE4jq9yv9Gtyj9n/A+hIBZ8pm
	5pv+zyD0Fdr13xX9BZtSEYeQRPfFQcr+HWhaZ6gFiTkDXjbALYeg911ODBjFI9jwgS022OSEwqX
	ngakN4nY4vrEkuylT9XsO8ep04f5LEUaNnT3vtNWTN7rBA5QFEum5exn0V7yZWXiI4yrfJe8LAC
	VdD3DVMwAtb2CYiBgMBfbkyEqVSQOyyaBVuzbZ2w5pc0vv0K+ItAagFvPzOi58aqZGB5GKAczIR
	k/TlUa1Zm5YTETJ3UcXOiFgyUUCHl5GymGwS3NN6n1ldcRCDE+WupI4zohN8adxnfiQMSdj5uB6
	at//pWQj9dpyzka3Tj4pcQg2mKMR+WcBx7FIN0URnt8ddBhl0DwXvgCrhpi3rc9T4m+9XlikZyt
	nCIk92gjKDwRn0yE=
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38b1487aeb9mr49567463eec.1.1798870459252;
        Fri, 01 Jan 2027 22:14:19 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:f140:d6db:d93e:6d3c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm106833860eec.1.2027.01.01.22.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:14:18 -0800 (PST)
Date: Fri, 1 Jan 2027 22:14:16 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Marek Vasut <marex@nabladev.com>
Cc: linux-input@vger.kernel.org, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Arnd Bergmann <arnd@arndb.de>, 
	Boerge Struempfel <bstruempfel@data-modul.com>, Ferass El Hafidi <funderscore@postmarketos.org>, 
	Hendrik Noack <hendrik-noack@gmx.de>
Subject: Re: [PATCH] Revert "Input: Fix spelling mistake in Kconfig "Modul"
 -> "Module""
Message-ID: <aziVsmMtrjy9lMXB@google.com>
References: <20270101162213.75594-1-marex@nabladev.com>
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
In-Reply-To: <20270101162213.75594-1-marex@nabladev.com>

On Fri, Jan 01, 2027 at 05:21:58PM +0100, Marek Vasut wrote:
> This reverts commit ca595ac271688cc168da722e6f70fcf6ae4266f6.
> 
> There is no spelling mistake in the Kconfig text. Fix it.
> 
> The company name is Data Modul , https://www.data-modul.com
> 
> Reported-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Signed-off-by: Marek Vasut <marex@nabladev.com>

Applied, thank you.

-- 
Dmitry
