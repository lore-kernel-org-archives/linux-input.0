Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138211;
	b=KcaP2uhfGCsdOS+6T171axUZy4EIqm83keFk8+AcJFaRA0VqyqlEiW7YjXRZP+Q1gqiJ
	 ceqXWHrV3cS5hpyZdhgJ6LsWwz+qf33x5W7d7n99q4Z/P+2kndVBXsDGWTJqWbZLdbRmJ
	 cQafGlMlO1wgEtzw4uXPoVn8Asxt+N655WfH778gRTn0Y9EfB0jRvW/vNEmSTXwmG+bVX
	 0aJFzEXyZX1ianAXo3O6ZjbXQtOSX7iyhYux1r9qjsCusocd1h21/rS6fn9Nm7KTVKXfn
	 FPd+Lx0Co34a+htjoKuFPSgtIUkI5tcEN2Uo8rA6/PyBwsqIbWU6TuOqoanWkBQTOOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138211;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o3bAn6Im2uFvGl/K9h86uslUwGF5/6fRBX9d7kUH7KA=;
	b=TDpn6N3hnn4LIp5A6kEbabcWfGbzhAZVzDJUBzikgvmN9EdZ/O1hRNJsi8RyieIN1uKs
	 qeeeoQJuZaixcAg9bzhkogR4WRXZEhgbOnR4RiuumYdWCl6hzHIYG0fL/cKt/iTFhkMbS
	 /2fEprsOI7gvmaF2GktX+aE4X2/yKTMQxUPi/w3Q1qc9xk/rzahwYr0DNqOG/J5De3f8s
	 8Z+LpXzoFvg/sIQEQk7N9ofXyQN5y6dGQPThihjf5rBWt2EiL6N0req8ZnyJcoH4S8nX7
	 j0rLJ30AXszXrNuM9hv5EyiIU16IioqQzcyhrrtwbtYvbrg4jkVAmS3TRMTYt574YXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=a9CzJ+Qj;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F24F606A320;
	Tue,  1 Dec 2026 15:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F24F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=a9CzJ+Qj
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 34B8D40904
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796138210; bh=o3bAn6Im2uFvGl/K9h86uslUwGF5/6fRBX9d7kUH7KA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=a9CzJ+QjdEa1yf8O/dPiQ4NCJCFv9SVUY6UL/bTYIO8m/MA5t7xYuSC/sGHGSlAPZ
	 aJIUdLStBmIsQBATMzvpvpAWTW7CjXRvkI9EDIhQNjySMc4051etR419c5qtpUIVbL
	 +9d+a9BjD78ajOgETQ2hDW25EZHlKIJJrWhK4KF/XGqwPT6ts0WSXyUTbdWd7Jb6wB
	 1S3pTz2K5XDVWUqtT6ykNXj6J+xq6HS1jM3fggMeJs/9QWFfpS30wdiIclyeKQkvcm
	 W7+ZkmCo4Vlo0tpnk/J6iZjcSC/LNvyG6HMfAPyaK0uMrcjVYC6CVvYzfe230haSBK
	 C41QdM5n3NoDA==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 34B8D40904;
	Tue,  1 Dec 2026 15:16:50 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Ilpo =?utf-8?Q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-doc@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>, Shuah
 Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, Jiri Kosina
 <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 linux-input@vger.kernel.org, Hans de Goede <hansg@kernel.org>, Vadim
 Pasternak <vadimp@nvidia.com>, platform-driver-x86@vger.kernel.org, LKML
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 0/3] docs: ABI: report a symbol that one file
 describes twice
In-Reply-To: <97567413-940f-f5d4-b1cb-3ba7c8acb73b@linux.intel.com>
References: <20261125221758.2535044-1-takano32@gmail.com>
 <179613666138.15932.15969604689082412217.b4-ty@b4>
 <877bhtgifb.fsf@trenco.lwn.net>
 <97567413-940f-f5d4-b1cb-3ba7c8acb73b@linux.intel.com>
Date: Tue, 01 Dec 2026 08:16:49 -0700
Message-ID: <87y0a9f2u6.fsf@trenco.lwn.net>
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

> On Tue, 1 Dec 2026, Jonathan Corbet wrote:
>
>> Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com> writes:
>>=20
>> > On Wed, 25 Nov 2026 22:17:55 +0000, TAKANO Mitsuhiro wrote:
>> >
>> >> check_issues() compares a symbol across files, but it skips the case
>> >> where one file describes the same symbol twice: the loop returns as
>> >> soon as the symbol has one file.  The ABI parser keys every entry on
>> >> its own, so a repeated symbol on one file is visible as two entries
>> >> that point at the same file.  Compare at that level.
>> >>=20
>> >> Doing so surfaces two entries that claim the same ABI:
>> >>=20
>> >> [...]
>> >
>> > Thank you for your contribution, it has been applied to my local
>> > review-ilpo-next branch. Note it will show up in the public
>> > platform-drivers-x86/review-ilpo-next branch only once I've pushed my
>> > local branch there, which might take a while.
>> >
>> > FYI [if applicable to your patch], as per Linus' policy change, also
>> > fixes are mostly routed through for-next unless the fix is for a
>> > commit introduced in the most recent cycle or is clearly a regression
>> > fix.
>> >
>> > The list of commits applied:
>> > [1/3] docs: ABI: mlxreg-io: Drop the second shutdown_unlock entry
>> >       commit: deb5935bf1d96df6f48ad94496255299b7fd3564
>> > [2/3] docs: ABI: hid-lenovo-go: Point one entry at the top-level attri=
bute
>> >       (no commit info)
>> > [3/3] docs: python: abi_parser: Detect a symbol repeated on one file
>> >       (no commit info)
>>=20
>> Um ... this is a docs build-system patch.  Why is that going through
>> your tree?
>
> I only took the first patch, rest is b4 making mess out of it in it's=20
> automatic thankyou emails. That "(no commit info)" there's no=20
> corresponding match in my tree for that change.
>
> Does that satisfy your concern or are you also worried over the first=20
> patch? I can drop the first patch if these are wanted in as a series?

Ah, OK, no all is well, sorry for the noise.

Thanks,

jon
