Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278881;
	b=dRMVMbEzIbb3PodKhi4C4bWo/gvG8V/S3WZnHcdI6O5I7PIiuRlVntawNaDYZj4ZEJnG
	 VdpyA4WOl4StlnIRgcBTmG6hU6Fja8Uv1w/d/MAI8orPya83q0Bl4uJS8s/8sKRG7D/Mx
	 N1k58V6x3F7pf3ulYcuCfmGCJwdxBNEizWHUWN8P0j1xDepns9iEe88bo8n6wVzibzAzQ
	 UvIcd5F9R/NODHWIJfm1NicLOfAgFzwfUYP0BuGItq/vkRukE7osIVDdp3owBeoxPdCru
	 iAm1xZN3aqfAtDF41Z7y0Otj7rg9mL/sV2J480nDiorf/QMV5e6WhvEKApVb4g/u0rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278881;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=1Xaf/u7TQTB3UzL/iR3bkLtU9OiqYzPK1tGyopO492I=;
	b=q50/YVGZ17pBC2kEwJiBbKpOYmUlLD64r9olEPtVcuUmzM82+lLm8xKSmD2agWdwswQ5
	 F6b+6jZ5A30NuBF1tniE6xTeIjLcSHX+wvQkw8PpqvFjyJqaxsnq0J//uuHvBsDjdCDCx
	 4RJhEQajMF1QgmJyw0+MqNGyCmcc6xXLuqZeYYO3RthH3B0isFPxsuGaA9XDjg0z8AhOZ
	 EfT7pKHnf/BxXUWNBmacuHdFVv36pZIrNWDAbfZXaT9g8xGTpn8nFYXimrx991g17J6DC
	 2ALkH9ABxeszZ38rPSUkFsOpR7e6DhQFz2leaS/PT1rn+/FDCKgIK1HiTrQG8AujqUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1nIU29N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 101CD606A332;
	Mon, 14 Dec 2026 20:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1nIU29N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 179851F01564;
	Mon, 14 Dec 2026 20:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278880;
	bh=1Xaf/u7TQTB3UzL/iR3bkLtU9OiqYzPK1tGyopO492I=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=D1nIU29NaSNI1XzJ91t1SNP4i/uKcB+avg1lWaI66ot4DAjARho3JnjwoQzETxILh
	 kNtYiE5sjJBEC7EC9QAhZTsoZG+rmGBGDPzB+/2qjLyH7qjJ1HSoIZp+Tu5ZS85VgH
	 13T+72j/3U3xsl7SVkfbDsyLSpjmL4IpLpY0+4iPFxE/WQo8uNeoTKDHC6nAXF2P7e
	 VvHD2ekpdTA+Ett9dNgt+ct8Nn66wPerj6LfSfTaq5UJLulg+XWsSF1qH5kgofxuSz
	 iC8nJJ7uvbaVwEZppjAWER4JrBItv4JVTz6RRTu/pNlFs/rKekj+S11+C1JeWwWSBA
	 A629X+xWrdimg==
Date: Mon, 14 Dec 2026 21:07:57 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Manuel Ebner <manuelebnerli@mailbox.org>
cc: Basavaraj Natikar <basavaraj.natikar@amd.com>, 
    Benjamin Tissoires <bentiss@kernel.org>, Ping Cheng <ping.cheng@wacom.com>, 
    Jason Gerecke <jason.gerecke@wacom.com>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drivers/hid: fix brackets in comments
In-Reply-To: <20261121085628.1430330-2-manuelebnerli@mailbox.org>
Message-ID: <6740r73o-35s9-ro10-s072-42rsn7415p90@xreary.bet>
References: <20261121085628.1430330-2-manuelebnerli@mailbox.org>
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

On Sat, 21 Nov 2026, Manuel Ebner wrote:

> Remove multiple ')' without opening '(' and add missing '(' in comments.
> 
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

