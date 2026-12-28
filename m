Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486339;
	b=BOmpdc0xK4J7XSQh1OL48lUNC3Kd3Mp0up0hoUCNXr3U26BDZCF+hdyT+TEAiX0poobx
	 pvCxS28X1Em1ePZ55ZpCJDFWEZb3D8yrHxqHk7iCCqmLN8YFLvciS6bpeaJgpNLqMjDCn
	 IBrKrGLiAAsjWdG5uXikYDs3IgonG7tJsgnQU6hM1geMTxawKShRLpKnCe6NTYDqvaNyF
	 hMnSIz/0yttq2l+0AKuWymapAL6dktI/efkEBsXJEZjldrkrIsJqJksC6qygHvyGbBg0/
	 hWzP48dbb9OpGceYtAJpZiK0AmCqmXLQajXuTpheoBRUFwTa6nxxMnYHcO89bn6My8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486339;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=A8ntZueS7jSan+bSKE2F3suB7PY8JPxmzYRLOsByd3k=;
	b=X1C3UX0cA1E0nHm3HCVyOJEHCGBMF3NeFtbfndug8ACHDEiEJIDbgaIRrXzabIk+xwKe
	 sINTbIXpWwM7BD3gzIc3aaYvfiPNfHVAhSPQoXTFvZoVN60C+URPQ4oF7TXFQzOAOFX4L
	 /7QqN5/MfCAjkOkerZV7gHiBfpYNR0RP9cTyKuIJ2ezDhs5bVKtu8AwPlGRr7hpCCw0cX
	 nKB+ruhmnQ6XUpf/ZyWz977OaIMOiRIWxNv/ILyn4Xh5/3nP6L93zuxVYeXK93mEDmlEx
	 yZ5JdZYvW6wM69TpzAtHaehvx4iqBpakWHCkuU/7lBZyhUH7OPJ1yESrTKc+i3xOyUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AP18tB5e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52D1606A31F;
	Mon, 28 Dec 2026 19:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AP18tB5e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1AAC1F000D9;
	Mon, 28 Dec 2026 19:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486338;
	bh=A8ntZueS7jSan+bSKE2F3suB7PY8JPxmzYRLOsByd3k=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=AP18tB5eOkAUsCbHtd9ZCOrWhjgdoNvN8GF2uQ9tGrEnddsEA+lnMxGaiqiOQ4Fqx
	 dgQAEtbQ/fAPoyGWmnO72SdYIqERluSjYFeCOivUhyRRF1eD4uCjRDLKVxHwPGSXb6
	 5KzDh6anIP3G8wo2wuFMn1za46Yy6oHXGlMRMWvLteTbiXrlAwvAjPoBqnQ3Fuwca5
	 x7FMujBeV2reQpEjz2K7joK9jrdBqrmrYaLUZCO4elEozIoT/Bi6FHRyYUNlD2dBFw
	 88PZdCKZUlSvstNbMhjwgfdVD13YT4DyfjeiPixIakK13e1mV1pqfRP9ZM1pGlsCOL
	 gsJ8yr5zrX70A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6CA73931060;
	Mon, 28 Dec 2026 19:32:18 +0000 (UTC)
Subject: Re: [git pull] Input updates for v7.5-rc0
From: pr-tracker-bot@kernel.org
In-Reply-To: <ay3AeooLvJt_KDm4@google.com>
References: <ay3AeooLvJt_KDm4@google.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ay3AeooLvJt_KDm4@google.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/dtor/input.git tags/input-for-v7.5-rc0
X-PR-Tracked-Commit-Id: 5dc4958ddcfbc9aab02dc9852bd36cda4d149514
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: b7d5acbd2ed2d948459701c0bb964db388121a71
Message-Id: <179848633740.1943044.13012649341783513707.pr-tracker-bot@kernel.org>
Date: Mon, 28 Dec 2026 19:32:17 +0000
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-input@vger.kernel.org
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 24 Dec 2026 17:02:03 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/dtor/input.git tags/input-for-v7.5-rc0

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/b7d5acbd2ed2d948459701c0bb964db388121a71

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
