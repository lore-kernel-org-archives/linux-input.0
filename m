Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015909;
	b=Ltotkj3ElAaqYQ5h9KnUwFpQ/6uNw7Fy1ul1P+/xLp5p5mx/tAHukSwBKpehiRrVGoU2
	 xMlcwFyG1zQOTWNJBlPASTJ3obZPvabTlLMDHvOPYPkc/ERX1sjxLSNPrLKjuegi4st06
	 4PtJo4Ya6j9KRFPGULvj9eR7Dpm7gqDVadVDvYOzymfZG4horMU2EYE+m1DhwqolU80zi
	 ETTappPZP/ehRh0VAf5XIdyFiXtjdUrcY2UXZUuvTZlYvYK1cdIQnxkg7AxluVOuwPbZ7
	 w+BvJiCcBiUXaVzDxfN/Zkqido+zKbQTkqNFKrqwPVS/kdhZNnfvnGRs+msWUtf2YCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=14FvWC+q8Bg8FTR01jNy4X1mr8xhjEvvU72ryzrgZfk=;
	b=iIy+UFDVPgmPDzE2e/GGKvsr1D4npY9TSH2kzOv0DgNtteXcFRKeeP+Sv4JSRZwQbxge
	 3ATDRi8fKeUCPSR1LjXT9W9KP0PUnNf4Zi+V1/AFq7aCJn4cjgtjkYRzU5JsaiPMKB1F0
	 zNTUm8G2EZeT4oWeX74golQ9SRe+aC0F1o7aRw26gDvv1il89+TUjaawKZK1Sa+1fchWC
	 ktYknN6akfJrBPk07brRaB6DLwqo6VEOI7MBr1KHgYS38Qi4hUeFEg7DtIM+kkf4jA52k
	 z/wTxI7JkFhIxirU7oO5aK7XT4MBQxivKrj4fiKG+MFm8KZP/su3GA1O81IRxp3axXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZS7gnSN;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0789606A333
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 08:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0789606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZS7gnSN
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1104350f8f.1
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 00:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798015907; x=1798620707; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=14FvWC+q8Bg8FTR01jNy4X1mr8xhjEvvU72ryzrgZfk=;
        b=EZS7gnSNzRpvrOqUjYh5kXFWXsPn93g9fTQt8IW0lZZ8Ixh0/l4ldGt/CPaiV6huiT
         GGa2Oocpov32PcZR2VcZMI8iHKNuKcQd1WM463BdSWC+dBN7hDLaXBnsp1/+QotLKBSt
         YZIwG7dAbIED4ljOVRC4Mh2GtI/jvJDWGVJffqRwUnDAEnhA7SS4c4mlNLeiJPTzsw8d
         Ntbd2OqEw6dt+3+ntDapf9q4GpuQEJjdvAHXWueYWK7lMgUq85VjS0VhQ6b2nwhOFuGG
         IoVQeKYSqGvAmKuVr+eknCl7IR0dqeWxoPMPvS0RmQuYvyLFOEAgByIISRCpUiBiv5rV
         hpqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015907; x=1798620707;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14FvWC+q8Bg8FTR01jNy4X1mr8xhjEvvU72ryzrgZfk=;
        b=g4uN3cpeXoMno9P9NmF2dLAFl7s2zS77gLvC1eN0eR5zm585UTD30e94q3gEDzjS4a
         hgDiPqkkCuM4QQImaNKNgLKsRynESI8QpCnsKC1QnAbSu4AJ7WG5UtPejZZ9kr484tKc
         G+SBclvO9J6nmNFX3GQsJeXu9Crr1hC3JHSzIkYqtM16DWJoeGz+CiUnLmuSjAcBYPM0
         IzupXDmdRM4up+i0LLE22b/3Tu0LglM4Zw86tWyKJt//L+RCMqYfJ8fgCbUaJo9rPYtS
         c60GUk3qlkh3ISYcJKx85tpEjc5zV73fHrruob3vu5i1omI6YUEswCfiGN69P6pissKj
         hL9Q==
X-Forwarded-Encrypted: i=1; AL+hErFoMmSg/UvgTVSbymlvn0bY2WTQAs0DElAuephxBUGcdcKhnOB5owQ3OGlc2/1NIOPm7KujazYNq0wENw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHNb4cdBSeii54vYrAImX6jtjMgb/sbMMoXNOmsM6pbORftpehW
	5WOkilcBQZNaN/7bc9QSWw4L6VHQqZ8N9/NvXIJY0dhfl6OYPgMto+vI
X-Gm-Gg: AZFdTZdN3jaSBAX5krq0e/w9jnWoan8jruY3tT6pACG+5k8zh3kVTqR1MSEX9zLZGdj
	/W5GUpB0naN5z4pYAiuiBGF3lIRhTqPC4uNf6U36X1RsAiA//Hny2ihgixZMA4P5Fm7ox5qpl6r
	xe/kfAoA3Ik/dew5XMdmela93zTjk1FyP3lrqacnFrSZ+IYylWEwP23uTzEWYnBcJjHvpYhgfga
	u2bsl5/A9SX9+zp45gajCBkYr4WAV/n26KRQsNvHiVxDVdms9ndbmAZxI9aMyJvZk+1bKCjWly8
	SAF9Y2qT8/JWWZlEFUKpygdWdNC5vaHz6wHbPhBW5EJHXPEOvu01NcRSlxrnHiVoPvDMUGan6SS
	PBtzYsvKw08ecn3+B+PfoOpt+pkLXp88vBjI8+BK9W6iefpqm3eDtNensWzwydnBLktqq/zodz2
	YGKUUbMNZUYO3MHQ8VPrfI2FEqDx/fCxY1n2WgUTcS+XpKR5/RwsY6mFUpRL6i/ueCnIn9DFUcA
	Du+IBoxcNBgKjiVkbPzLO7IQgbQ0FFNgm3bxtz4sK9fCioY07ZE4XEbeWng7kxB1bLWHnl2xU57
	Oc9t6lcR6Nq+v4wdsynoHDezspVElj2uX9NQSMPQOQ4=
X-Received: by 2002:a05:6000:2510:b0:48e:60a7:e0bd with SMTP id ffacd0b85a97d-4f00dc0adc8mr9708236f8f.17.1798015907263;
        Wed, 23 Dec 2026 00:51:47 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm4467887f8f.0.2026.12.23.00.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:51:46 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: jic23@kernel.org
Cc: srinivas.pandruvada@linux.intel.com,
	jikos@kernel.org,
	bentiss@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] iio: hid-sensors: Apply the unit exponent to the report interval
Date: Wed, 23 Dec 2026 09:51:41 +0100
Message-ID: <20261223085141.22655-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222173820.31f6c0cb@jic23-hlaptop>
References: <20261222094123.30757-1-igallaecus@gmail.com> <20261222094123.30757-3-igallaecus@gmail.com> <20261222173820.31f6c0cb@jic23-hlaptop>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 22 Dec 2026 17:38:20 +0000, Jonathan Cameron wrote:
> Also sashiko failed to apply this. Probably a base issue or missing
> dependencies.

It's the base. The series is on top of fixes-togreg, because this patch
touches the code added by "iio: hid-sensors: Limit the poll interval when
powering on". I'll use --base in v2 so that the tools can see it.

> I think can just do
>
> 	return min(msecs, S32_MAX); as positive constant and a u64 as inputs.
>
> Generally we try to avoid forcing types for these as they often end up
> wrong.

Yes, I'll change it in v2.

Regards,
Ignacio
