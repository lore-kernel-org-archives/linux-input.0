Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125575;
	b=0WWTW+SrCZ4VqaLr5iU0cHlyBhQJCG8lGaNS5BYDpRzolZJJTtS1QcuqN9oN/UPh8+pa
	 OwdxtSshn82i49VORJDI39blHUB6SIwKa4gbx1pysJsOCm2wHU/uIWG+rRAtbl2cJcOWN
	 3E3AhQegoRTzadBl4G3iuhBmSU5NRpHUKM/cVUh0gqIzja8lOhBqonVN3eDoObEQ/i3XI
	 Iawo5YzWyyJHFlMFexvkc6nlu12J8fmQ92S8/r1peeTVk4XB1Dht0ij20kUmIb0CopC3j
	 bckUoAxZd+OhhTFykx80OigBQR8w7fjli/JMuFoOUktw2ra2vkXZLg3pSxmUujXhK+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125575;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=brPTY5M/Ac3hNiQPIDnfxsrCrb8XpFG7Z8oV0TwKC1A=;
	b=hDuBSNaN12XMt9LWyiVqEhvaBetFG7lspfFsHUHn3qR9hXF2UZLz3A6nr+qxuUgLmlwx
	 CNpg742KEaZgpltPAUbEMHbw8oa+BV6RdfMONMSI3aZ/gN7ALqrwjr0eZgE6rEVGGeMfj
	 QTGtDTX/iC+MmYvDbu8pABB66c/pvvNnB45Vt40/E4ZZjirEY7v/74oSAgcVIB3kffNDA
	 C4vTCte/v88c7UyWuFbQwz/E7bYSzaMnaLOzvvgcgHcRIiEf0yBxpfjKrEgiU2XxsePWB
	 zxWdrTAJysQq3ORXSaMm1L7Y7J1vz0RwtTshOmeLmA2RgkC8wZd0UV3xSHJdcvDXkmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMhZMLnY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FA3606A31A;
	Tue,  1 Dec 2026 11:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMhZMLnY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A85731F000C1;
	Tue,  1 Dec 2026 11:46:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125575;
	bh=brPTY5M/Ac3hNiQPIDnfxsrCrb8XpFG7Z8oV0TwKC1A=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=mMhZMLnYIv3UD5m8bK5ehlNpgdGNFU/0iMf369j3CduKlQ63f7jGM3vr9SEURxHJu
	 zKQGd9bfqHzoEq9c1aZ7J+g2p84+B8tZkbVNsh7H/mBeTZwAxL7cMVyEEZqmTdtRrh
	 7N321RXWBkdHUwqCZP4lE64IuKC/FFqMQadZeuSBtKdF1xsWm2kay5uM2z6CCckR+U
	 SoKe9mU8sxwKgAfilSoDYKnkXY63V6OmijIbne9Yowxv4Oqn1K582/B0zABUPM+HFV
	 k2wAyOSiJoaabJb1D6iHyF1PJkCjsSogjg0xi6lY3kJYQFbrjN8Lt6XYZgg9Bs7051
	 /KHHjlCEAC2cg==
Date: Tue, 1 Dec 2026 12:46:12 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Derek John Clark <derekjohn.clark@gmail.com>
cc: Aditya Dash <mradityadash@gmail.com>, 
    Benjamin Tissoires <bentiss@kernel.org>, 
    Mark Pearson <mpearson-lenovo@squebb.ca>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/7] HID: hid-lenovo-go: fix controller
 configuration
In-Reply-To: <0110o9ps-299n-qq8r-ro27-qqor7782so77@xreary.bet>
Message-ID: <9446o670-n5pq-3s20-24s9-4r6889562919@xreary.bet>
References: <cover.1788222001.git.mradityadash@gmail.com> <CAFqHKTkStExZHvFKP0Kh8USQaGfx0jXO5QmvY4vNhT0eB6ENSw@mail.gmail.com> <0110o9ps-299n-qq8r-ro27-qqor7782so77@xreary.bet>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Thu, 19 Nov 2026, Jiri Kosina wrote:

> > For the series:
> > Reviewed-by: Derek J. Clark <derekjohn.clark@gmail.com>
> > Tested-by: Derek J. Clark <derekjohn.clark@gmail.com>
> 
> Thanks.
> 
> > Jiri,
> > Aditya didn't tag stable in Cc for the fixes tags, do you mind adding
> > that when you pull?
> 
> I don't particularly care about -stable, so if you want the tags there, 
> please let me know which ones should be added where (or ideally respin the 
> series with the tags added).

This is now in hid.git#for-7.5/lenovo. Once merged in Linus' tree, it can 
be submitted to stable independently. They will probably just pick it up 
autoimatically anyway.

-- 
Jiri Kosina
SUSE Labs

