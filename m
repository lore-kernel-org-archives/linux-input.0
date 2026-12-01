Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136897;
	b=o42xq5r0dq3fAR8IfVNr7NmmvCyB5pv/O1JBnFhhY1L7mK33a+rgee67NzLFqAuWobDE
	 9RRfU7EMrB+2iDGHgVBUPxP3EUF/WJKTCQEJHbPAD0vgf3yzu+vpyDa1ldaXQS3SWpCK+
	 iJlGauzU14yLjwATP5dLHo0tauArDa2O9XTFSRYXd34hhLhrHb9XD2njvEzPl/fZeqgGL
	 52KW4aN7UFMVNK6APUoHgkxVBNrvOQLoUAuRJVzoDFYZg8zkAZzv4SPmTcUvDkcTKVTaE
	 2dmw+fN/52qLnfzdCXOtPiBeBpO9EasurZI0jYVQc2KihmIiL/FyvvEJvH5A1y+q3ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136897;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j++QqJKCr1BxrstygPIHrQUkS7X8En0B6Ei7NoNZywg=;
	b=JHbdY0mH4z7XGB9XnK7oUkvsXrPG5tKgTm6Ft51UwHVllsewYstGk7Smt6wgWCtgY7eE
	 aPz9iYPoyqL/sLw3g0MR92c/OlsKFMt2vluUFuuEAaBX4cjr3wIr13+DdPRyrFYl8S5R2
	 05ddgA97FxIaoqzhLYCFJmDIpPgKOUiVYjAXAk8JiZLDFG+JACMbS1uk8gGKIgdmBj1Z0
	 OaiCQhY3m9j1Hle2KH5ODgrhNzok7ZVO3eLN27OFvO7sH0LluHVlWDB7C0qn1HA4MaA6m
	 23BR5xSH0EkDRc2QBj8LmtkH17il8K44KcdQ/dRvcXp/Nempsx/1wINwhwUIEArBRPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=jp4uOazB;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA710606A320;
	Tue,  1 Dec 2026 14:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA710606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=jp4uOazB
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net C151B410CA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796136889; bh=j++QqJKCr1BxrstygPIHrQUkS7X8En0B6Ei7NoNZywg=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=jp4uOazB7g0U0l8wmrB7fR8FVl0PiKjmd+zTDHFEbPXZbycBiujfgn69admXNXG24
	 Vn8YHtzzmusLxy8vK3QUQxRoqV0Qj2LdJO4ZN5uAK/HcA3nUQJ93FQxJj7tSPzPHKh
	 AQKimtdI3uBdDmfNAx+y39l5PyWyfaRID8s8C5fmoTEildLnnwjeAJWG7EKa9kMJzV
	 OirXu0oWEbHtGDRxGkqfNoys+aZGYO+WwOZcwTR8Q/nXqKba9qmlX4md7+zJsv+yEW
	 caL0BOJZEfWvQDePwjX8j5DuW/hyTftElbqQimyM0vpkUFNpP3ITu/Wwu1O6S7ygLn
	 SXPF5MNsq2PDg==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id C151B410CA;
	Tue,  1 Dec 2026 14:54:49 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Ilpo =?utf-8?Q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 linux-doc@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Mauro Carvalho Chehab
 <mchehab+huawei@kernel.org>, Jiri Kosina <jikos@kernel.org>, Benjamin
 Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, Hans de Goede
 <hansg@kernel.org>, Vadim Pasternak <vadimp@nvidia.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] docs: ABI: report a symbol that one file
 describes twice
In-Reply-To: <179613666138.15932.15969604689082412217.b4-ty@b4>
References: <20261125221758.2535044-1-takano32@gmail.com>
 <179613666138.15932.15969604689082412217.b4-ty@b4>
Date: Tue, 01 Dec 2026 07:54:48 -0700
Message-ID: <877bhtgifb.fsf@trenco.lwn.net>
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
Content-Transfer-Encoding: quoted-printable

Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com> writes:

> On Wed, 25 Nov 2026 22:17:55 +0000, TAKANO Mitsuhiro wrote:
>
>> check_issues() compares a symbol across files, but it skips the case
>> where one file describes the same symbol twice: the loop returns as
>> soon as the symbol has one file.  The ABI parser keys every entry on
>> its own, so a repeated symbol on one file is visible as two entries
>> that point at the same file.  Compare at that level.
>>=20
>> Doing so surfaces two entries that claim the same ABI:
>>=20
>> [...]
>
> Thank you for your contribution, it has been applied to my local
> review-ilpo-next branch. Note it will show up in the public
> platform-drivers-x86/review-ilpo-next branch only once I've pushed my
> local branch there, which might take a while.
>
> FYI [if applicable to your patch], as per Linus' policy change, also
> fixes are mostly routed through for-next unless the fix is for a
> commit introduced in the most recent cycle or is clearly a regression
> fix.
>
> The list of commits applied:
> [1/3] docs: ABI: mlxreg-io: Drop the second shutdown_unlock entry
>       commit: deb5935bf1d96df6f48ad94496255299b7fd3564
> [2/3] docs: ABI: hid-lenovo-go: Point one entry at the top-level attribute
>       (no commit info)
> [3/3] docs: python: abi_parser: Detect a symbol repeated on one file
>       (no commit info)

Um ... this is a docs build-system patch.  Why is that going through
your tree?

Thanks,

jon
