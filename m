Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126479;
	b=y3dSTsSosarS24HvS2zQNAAJn+KGlblakYca2ua2/PR/AUlzqALqjl4apznd8udnCWaj
	 vsSsNMOB/4JhwhASATpis/qgZ/Bw37RTy3usnc2ETSFrbbhrTU614xqIosC6PvmlrNkca
	 iDKo3XoNuojVQ6k7M7nU1UHFHsXkpgvGqjSSkC1QUKFo9dcBZiOikj6BZm5odX8l2YbuZ
	 jbUEmWD8cLweprK0vdk3L+O1lh4Qef3si6m+ltJPi043Z8Absbe4208LBEFdcHuizuCgb
	 GQJyoP92N0ibDztOQd3DyUXXQaYs45/YmF4TqStjK4k97uDBZqOeT9C0n5Jor2WSIcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126479;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=frm5zYb1eJ+vWKNRl/icoHqhQ7FBavMDGh9wFCQmXNs=;
	b=zOyLFnic1RjPy9lZ7iK7sJH7BLrTXwmfz4wcrG3DAmnKyERBXBKEb5TjV47kIdLWhxgF
	 11UmN4LsK/wdKJ5a8VM29pz+V/vs9THVC9RvzOlpaGyl7Cxn8XaIrkYYvoBnjL/PQm+zA
	 oeQoLrZ70HhpgwPA9TcHOwkiPa7vs8xxeadWsWkZEdrtrOvBqBB0+zZ7pR7Iqkk8eR0by
	 Qy4vyxKsmA3Zf/tBJZXS9mqc5Z+qfx3noT/dTPnDBw6YN9Pw/hnuLOF7SWt0b/bKVIIh0
	 xaDJPXyxKMvHCL3Rd3mtQW/Ux2uhvkTYwvPQF4VlOxQgphfJA1gwqORW18PQBNY7s8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHkFtAza;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F8B606A31A;
	Tue,  1 Dec 2026 12:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHkFtAza
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91EED1F000C1;
	Tue,  1 Dec 2026 12:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126479;
	bh=frm5zYb1eJ+vWKNRl/icoHqhQ7FBavMDGh9wFCQmXNs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=BHkFtAzaAPNLDjIVt1X/owtOFc5y7pBvjYjPgUZqI+UNjO4OLPutO08zdMLEX0e29
	 1jKkU1BXNycYRY42tdBykiawm1n2ga3GdvIFjOcFCM/j2177kjMWZsBO90bHrzhSwt
	 m9J9MkbtzAGe3TVLpIQZOhanYAoNPaE5GPW9jOdk/t2VW4aHYlf95u7SC+I/vom03I
	 X19CDrsmclZosU+qPr2OFk331XuJFOTp1pUG1FGpSg2nCh0FHck/IFhr2MSG7XrB3U
	 5eAn1q335LHgT8XmTAK6on0l3UWtzkFE7pHia4oFEDSOs/z7O2NoHlKqO9GJl0lEHz
	 P3e35NWUeQsug==
Date: Tue, 1 Dec 2026 13:01:16 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Jiale Yao <yaojiale02@163.com>
cc: =?ISO-8859-15?Q?Bruno_Pr=E9mont?= <bonbons@linux-vserver.org>, 
    Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] HID: picolcd: validate debug report lengths
In-Reply-To: <20261028050916.139950-1-yaojiale02@163.com>
Message-ID: <n61oo8p5-oq74-o3s6-q07p-56qq38pnrq3o@xreary.bet>
References: <20261028050916.139950-1-yaojiale02@163.com>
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

On Wed, 28 Oct 2026, Jiale Yao wrote:

> picolcd_debug_raw_event() decodes several fixed-format reports without
> first checking that the device supplied enough bytes for the fields it
> reads.  A short report can therefore make the debug path read beyond the
> HID input buffer.
> 
> Determine the minimum length for each decoded report and ignore reports
> that are too short before accessing their payload.
> 
> Fixes: fabdbf2fd22f ("HID: picoLCD: split driver code")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jiale Yao <yaojiale02@163.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

