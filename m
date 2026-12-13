Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181892;
	b=QwA5fksNTcU3HSuyyESMzub9FioXjuTO2lDQV/ysoxjTevx8B0+9j+defeP+/7V6sNjG
	 fzVS2oJL5gmVH9SPXxupbTmCEkIgyHFkqg3MjJO7OohCUaor/fCTOwmkxfouncCy6ZJNE
	 jv2viLIL0fgieGW16UF0uWB/prCCPNTeAMQkR4/TpEPFNB5Boxt0CpAj/IVqMOhPXZjzA
	 T/CygTP6KMGC3WGqE6zz75/PriE156Qqh+4L4WbJX3SNrs2aWMKYyKfXXVtcbpE1CWtkV
	 wYBArjDPAh7bnlXWyfPMPs+VxMreIgs2AeUcUzSZuQmwgS750IMd28iscghy539mmoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181892;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=/OUWV/DARNzJLrtE/C+qJPfrtOwd9WBp3bmDoWZmiWE=;
	b=tZF0Tl5eC7D9KssefG7o+fHyy6w5SoHlVm8ju93qPtf7ASM3hXhmTx8PDc7DQ945VOzO
	 ZtAxn5CG/T1RnY7CgSwOVqUU7TnSlAjR7HqTv1BJCLImR7G8c9omKy8K0ilNK2gDvmZPW
	 yDTzO51iOEfxfypk1ik5K9GNEsh54mHt7CGsmYOGLwt0DJMQGpaDreF2uD83UquxfGg7h
	 cvFZ5ErBZ4lFbNjnU+kJSwFULJAco0JMvQfWYsME0YyXUJzqv1d08NHlDQmUyC3yCWphy
	 GM4j6Qir7RuhSqBiVSLEP0GTAWpDcmkvhNm+K8Uqo2wx1PzsI3fST0ebT16oq4kbp+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=by1bH6IZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993F2606A31D;
	Sun, 13 Dec 2026 17:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=by1bH6IZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 736D41F00936;
	Sun, 13 Dec 2026 17:11:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181892;
	bh=/OUWV/DARNzJLrtE/C+qJPfrtOwd9WBp3bmDoWZmiWE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=by1bH6IZwKh/ArDBqdTlfSNxqFGo52D5JfsJr1C/0QRIZW69yyB+Fb8RocTkphEaU
	 3Bsxk3ABMGI31+wCqFIFuWSqhSbjQ/IkS5eaZGcJgA+izA9/lLVNo5/5PPSyDjMRTX
	 Cm0lHsLMVPcZXsh0YbndZPzyxKbfJT+Jp+J9MamFYgtanN+X2t+YhPgNyELl1obnJy
	 fEAWoiU1RGf9fGQO9A3Xsol/lXisC/3jd3U0BZxmrFL9IHIA3o2CZKchNb704wCoHx
	 Nw+FirlzSgaTlaXCdAIu7hY2/PjPPDWqQYSfJBzGHiZe+JFXS14mpMDfmhRdiLCDng
	 G5oB0ukhqBYtA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 68FAE3808236;
	Sun, 13 Dec 2026 17:11:32 +0000 (UTC)
Subject: Re: [git pull] Input updates for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <ax5J7SOBViuHckrS@google.com>
References: <ax5J7SOBViuHckrS@google.com>
X-PR-Tracked-List-Id: <linux-input.vger.kernel.org>
X-PR-Tracked-Message-Id: <ax5J7SOBViuHckrS@google.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/dtor/input.git tags/input-for-v7.4-rc6
X-PR-Tracked-Commit-Id: 8d10f234c04e86a30d75ce3d965a6c339cb88dd4
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ee7f1a0b2eb3589f4d35f49c492af03362f90fff
Message-Id: <179718189135.1906277.6234804303266644152.pr-tracker-bot@kernel.org>
Date: Sun, 13 Dec 2026 17:11:31 +0000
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

The pull request you sent on Sat, 12 Dec 2026 23:32:03 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/dtor/input.git tags/input-for-v7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ee7f1a0b2eb3589f4d35f49c492af03362f90fff

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
