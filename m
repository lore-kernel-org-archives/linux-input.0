Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384481;
	b=RK93IeoyQNhC1EDXzggyd/GztEbHxubgpI7sq8ykghtla76fyAkG63G+JjOb3cTWqN1t
	 TeiDDJYBr/FzUITZym/06jPjkAgXd0nfrrjYCp54OAtWRpoAKLuL/wG8LpP6XXI6ktAXm
	 EMC48Dbm4bTnBgQ90Ix9cgmzSkVokkn4d1kgNP4C9n+K7hN0zlVgJ7KhwRJt6Dt4PZ2CD
	 W+MRZug2zTyv8r84e0f8LuHW4BaIjDt4u7sVYe4uCqTBCSg5bhZFY9WMbMz+5C4PxbOla
	 H7kqa2nPVLzmEeudCSCg/D2aCVVQMbtfWOa1zdPCTrko2rpCdWYFmm8iOqPabSsAfFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=iRZRbwwfVIUClyE2XcoSBpfEmW6VF6Y4CG6wpYIuysw=;
	b=YAemw87QIzk9m60KMdAqe3jhMROWfw9s1k4RXmk0wDRggLhliOY+djutlTcOJd4YVVug
	 sXIa5djgMlyCmktR8asAsP1NUsVBZv7dqCb84hODEzhj8I7ApyJ5VFY2nutijexsZVxAf
	 7Euqt8f701gS0h7fD5O9WDT8EhAQ6Vk5jm86BkwhnVnt9gtafQW9uYLMRdZAG04QNwvIj
	 bT7YF4KhqhIHEacsSTC+0FVk2UijtlU0wtSu3Mjx9oI2zr9zyDYusF4/BUzHMtZ2RPI+f
	 NgzyJbt6IVLa767dqUn0nQLNeC2v6KzsH8ZSdYlLoEbHsxUualtcJ74ZYTs88RKUzEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaSRg4qC;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E3D606A324
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 01:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E3D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaSRg4qC
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so3292124c88.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 17:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797384480; x=1797989280; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iRZRbwwfVIUClyE2XcoSBpfEmW6VF6Y4CG6wpYIuysw=;
        b=LaSRg4qCTPeRCI3I5y+AlV3vOhKAi8EdLGlPHBMXwWiyhHBJgCDu+zLx59r06dz3cg
         sqyETQjr3NovexEV1rIvGdH7yw1V0uR3/3zplFO/RdAz9vUdhMFwq4BINQ8qO5SacZEL
         MFm4aqqn7UHSMA0sBA8VEGy/tM1PrwHHRFBQWIr9qImNc7BL37EGMh7yvEwImzW7hwg+
         8l0iy/wcoj21hupq3IbtuJyVyuSmaNeyCSJOLNbqGJD7uKds8mN2G9xIunJNvVE5P1Zq
         gstQwv2I6at5XMMz30PTFrEQuKzxwFoEqChos4958ba0qb03uknmbvq2HM7tpc6JfC82
         /mXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797384480; x=1797989280;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iRZRbwwfVIUClyE2XcoSBpfEmW6VF6Y4CG6wpYIuysw=;
        b=WUAMeZJk8SMje4x/2IxDAGRBCiNhzcBg5ych2jk47Z1tZISRd+8SAtWVLKaygfGuE3
         /RGuRbVKDf8YcIgwX3aCA7xwMWc+n4YyF4qB5YkEBDsaVLfsQ/86SfBfNFfwr7d9gpy2
         FDaqffgBy/h0kSKTl7MX2wXOYUpSXRkfaCRfG04YQ8+AHJqjNYZ0BMiqvwNdY2BG1ayJ
         NbROw+KELGE+lqEJJZB76y8PNDmSRH32lH/qKqmTvuTRn0S5ShPGJmF7NrM4dMi44F9d
         Ruckf+yx12ZFUOtqAya8NQmu+SpBlRPzjWHGwtKUwAOw+6BlctRfDn/q1fsNhEoYLYIa
         PG3Q==
X-Gm-Message-State: AB4q+uFxjVwbSR5FcGQKOBc/ojnbk2JGBWKA342hvih81cQ5fwhsuQQw
	HtsppdQUJaQ3mGt/IQ3/MGOIWj42TkZEgIusYvdj5Aexl6d0ftI60E5L
X-Gm-Gg: AZFdTZcvvQY8ebw0S8Nx8zvmKV89Mf4PkfE2xOuYabFB3ziTYYr6grq1ohXzkRAtyC/
	0wInRFIsDzaVHD1kJIuy+WfSkEnQmwZCvXUH40B98Dm/E38N9GUX7asxiCm/eEfcZ5Bz/81R8ks
	5AA/NAvBy5WaVtDBEK+slolL02sDTMqP+Ouy9nApmrnnVSApj6umKH843BWcCsg27IVL+GtZhC9
	EFAoOaSn9Y6e5d0LRDD0JYyRXta/GqPSeJVtHBV7i28J4KOmmJg0z2KUUXGVt17xX2qeJ8eunb8
	Gmb6BR96mGGI/3IfTqiivFQnz3+Fg65DfgQ+8ljBQF2F8FAbT8jsR5XnwLezLpo6ur7JzXeVBKS
	fCVXvf9hsgA5+xneOqDhUzusCewoFefhkqF5f9Ix/HFXJRmyUjy2pe1I0/i86eDIof2LFXUlL33
	JB2h6A4wlbPhzG5WT3oFJp0SiFdNnf0xT37tOoKnowz6DwklzttpkbDANqelQ4fu/LtJecBcT5Q
	+kLawBbkZFtGROucbT2RkDM4aI2EoQ8pXx5j+bEFoxvqp5Fs5O+3JhKvgj5MA7Q/B78aabjLnoc
	COWtfQ0l9NYRCg4+4bo0MG8SMXzxDRB4WpTt6a2AQMlk5n0iJS8adDIc8Q7NkFrcRFsETM4BgHy
	I3G4MPwC7ZZlhqMFq
X-Received: by 2002:a05:701a:cc8c:20b0:1b3:a8a3:c6de with SMTP id a92af1059eb24-1b8ebdf260emr638396c88.5.1797384479843;
        Tue, 15 Dec 2026 17:27:59 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:4190:c5e8:3057:f27a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm7240326c88.0.2026.12.15.17.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:27:59 -0800 (PST)
Date: Tue, 15 Dec 2026 17:27:56 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: weidongw@illinois.edu
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: spaceball - zero the driver state on allocation
Message-ID: <ayHpFS8-bTO5Gj0D@google.com>
References: <20261214-kbug-l2855-v1-1-4c683af63ae7@illinois.edu>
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
In-Reply-To: <20261214-kbug-l2855-v1-1-4c683af63ae7@illinois.edu>

On Mon, Dec 14, 2026 at 09:29:13PM -0600, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> spaceball_connect() allocates struct spaceball with kmalloc_obj() and
> never sets idx or escape before serio_open() enables the receive
> handler. The first bytes received are then stored at data[idx++] with
> an uninitialized signed idx, which can write before the buffer.
> 
> Allocate the structure with kzalloc_obj() so both fields start at zero.
> 
> Found by a static analysis tool.
> 
> Fixes: 17dd3f0f7aa7 ("[PATCH] drivers/input/joystick: convert to dynamic input_dev allocation")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Applied, thank you.

-- 
Dmitry
