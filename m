Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672706;
	b=2QIDJaeUZ0TfiKN3FHYI/1rkYxj0KnJbHQCOkr6p1q/sL7M6TWltOkY++nRX36qf8yrG
	 LNCnKYu7AZfWhGI2H/q+QXlo/NiYAanArU3bLjGB4khAAKAePPQFB3YrOgANR2ed5CfAg
	 O4o8t8PF5SIUVFnXEE8V2jZu9BwcXN5LiqkHUrUBtMGeITevFSesqNA6MwLtggUUDTM1V
	 CrId4Y2j1POkqaiCAq8PE8Rb8+uwniROlUwDmq2JJz0ppT1W47MYpbDJmEE8KcabsXtTe
	 2Q3pP5dIInanirWdHnHfrPb1vhYWfQSLvvA4p91WC33TG+giwubb3qdpvEd+VfzA5NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672706;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=yLBMEtUsaaV7ETYzFEispBQYNRJU7XNdLjbsvk9kqhU=;
	b=MuNMUpkAcZ/Aptuag4QgSDpmtuPK/jsx4h5w0yPrq9Fs6EURRn/XifBS8M0q9j6Xmo33
	 5EpjiQTnRmQmQOTgI8Qy7fS/Y7uu241bnktZCJ4UywpA3tNJROZz7f4Fw6yU5NnJmGwik
	 48jhnA9QvpU1A8kr+QZ5v1EpBrekHBfKN4qii+cYIb9DgY3kN4aY0fnN0isDHFI4sFFYE
	 9HxBp3wBr6crKQMC3ME8ZANLoknGNMLRfw94sL01nY+B8c7SPYtBQaMyuhZ+XbkhtvDdn
	 QCFOAosxHyddu49TOyYo5ozYs4C0qqVsu4cwWwRCTZXO4PEqXm4FiMu/mFo9bsdD0Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=stCphou4;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C925606A32F;
	Mon,  7 Dec 2026 19:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C925606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=stCphou4
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 9AC1040662
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796672705; bh=yLBMEtUsaaV7ETYzFEispBQYNRJU7XNdLjbsvk9kqhU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=stCphou4u6P4N89dGTKI/fBALTCau4XwYDnDg45NShiC1if4TeP49fxfU88ubn7fu
	 KpmWhbX/ClJ8b+Rm5IHnOabkZ/jZIRzmTpHrD+sNS+jx51TSzUed0a+EZDVBVZubts
	 v9Th2gYyRky9q2O/X3vRAm9xVDHRHPNMSe2HMDmgGCTNgP1Yr44t3J4Wmbsy79uHhK
	 tJFTbVAl+eYEFmNUjaHII27iQeUSpGERhyYbBXoK4saPnHvvSiyIRrM6H3b/JZzWFF
	 BFRRawfOhmUQuoxiSkR7Pdf9+YvzS2WtFzh7kH0DIrcEWalTppVQRPUch+8L/ZZ1aT
	 E3FQdr0pz9G4g==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 9AC1040662;
	Mon,  7 Dec 2026 19:45:05 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: TAKANO Mitsuhiro <takano32@gmail.com>, linux-doc@vger.kernel.org
Cc: Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Mauro Carvalho Chehab
 <mchehab+huawei@kernel.org>, Jiri Kosina <jikos@kernel.org>, Benjamin
 Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, Hans de Goede
 <hansg@kernel.org>, Ilpo =?utf-8?Q?J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, Vadim
 Pasternak <vadimp@nvidia.com>, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>
Subject: Re: [PATCH v2 0/3] docs: ABI: report a symbol that one file
 describes twice
In-Reply-To: <20261125221758.2535044-1-takano32@gmail.com>
References: <20261125221758.2535044-1-takano32@gmail.com>
Date: Mon, 07 Dec 2026 12:45:04 -0700
Message-ID: <87v75427un.fsf@trenco.lwn.net>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

TAKANO Mitsuhiro <takano32@gmail.com> writes:

> check_issues() compares a symbol across files, but it skips the case
> where one file describes the same symbol twice: the loop returns as
> soon as the symbol has one file.  The ABI parser keys every entry on
> its own, so a repeated symbol on one file is visible as two entries
> that point at the same file.  Compare at that level.
>
> Doing so surfaces two entries that claim the same ABI:
>
>   - shutdown_unlock in sysfs-driver-mlxreg-io, described once in the
>     October 2021 block and again in May 2025 with a different default;
>   - the internal MCU protocol_version in sysfs-driver-hid-lenovo-go,
>     whose entry carries right_handle/, the group the removable
>     controller lives in.
>
> The two documentation fixes come first, so the tree does not gain
> warnings in the middle of the series, and the checker is added last.
>
> Four symbols are described by two files each.  That is legitimate when
> two drivers expose an attribute with the same name for different
> devices, as hid-lenovo-go and hid-lenovo-go-s do, so the cross-file
> case keeps being reported, but as information rather than as a
> warning.
>
> The first version was posted on 2026-11-25:
>
> https://lore.kernel.org/all/20261125190742.2420486-1-takano32@gmail.com/
>
> This version points the internal MCU entry at the top-level attribute,
> which is where sysfs_create_groups() puts it since mcu_attr_group has
> no name, and the checker keeps its warning for an entry that ends up
> without a file, counts lines rather than occurrences, and drops an
> unused loop key.
>
> An AI coding assistant found the two duplicate entries and drafted the
> checker.  The counts above come from running get_abi.py validate
> before and after; the paths and the group were read from the driver,
> not from the document being fixed.
>
> TAKANO Mitsuhiro (3):
>   docs: ABI: mlxreg-io: Drop the second shutdown_unlock entry
>   docs: ABI: hid-lenovo-go: Point one entry at the top-level attribute
>   docs: python: abi_parser: Detect a symbol repeated on one file
>
>  .../ABI/stable/sysfs-driver-mlxreg-io         | 12 -----
>  .../ABI/testing/sysfs-driver-hid-lenovo-go    |  2 +-
>  tools/lib/python/abi/abi_parser.py            | 48 ++++++++++++-------
>  3 files changed, 33 insertions(+), 29 deletions(-)

Patches 2 and 3 applied, thanks.

jon
