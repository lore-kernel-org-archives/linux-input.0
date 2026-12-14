Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218666;
	b=ExIHtkNXPdvIjm/HUGOYP5FYnvNvPtmXI0XULH7CSPURbT+kj4C9NkhBJl9kCGmmEgQm
	 vgMuSh7RTDNZGA82mMZl8PK+HRWnO0NbbFCmRJ+Br5ojQjX6zy+P2lcAk6R+Bh/Mbg0bb
	 QDGPwviApu8aTNnYBFb4KM6iaipnHqWRLxEbKcsbSPCIVnbE8SnXv3/kk8bldV9gKLXP3
	 cXJytx8FXgwtrXOcSoND7bvgVtJquyoCie1N7uJRlcEbZceXhTedEloygR2B7VGipDT2e
	 ElXTTO7xRHBU/eR5gzDCMBAOaoBCbANgHEAqITOf0bBKUjFOHhr8L3pHlKpY5xXcjKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PmtqxiseqmIeD0c8dJC5qWH0e3p61ID8sewRcUPFZC0=;
	b=HJJ0TyhfFwfMxS/LRyIOdjhmvbIPsNGVev4Bbz1g/Y8109DoaJzSiiXSEUgpxWGSTJLV
	 AnNvqKB3E/UegS29k/m4il07ltQ4QvjhZ+5DAVPT4FCaItJux8eUR6CtfRX903woGr8er
	 TCk5n9loW/vLrO/Zqs0Jw+Msa8jLRDV28R9iJa3VQ07MKkQvw8u+6O6DqFl9GI9AoGURx
	 pE1JBHrfDSgT75XfD5PxVc1XkMpu5r8IGHyFzAl1mmOk9hAdFf2jMg1YWDtkeHj/6Ka7f
	 vipjJLWP2G4CT/DBAL74O+LsYat4hQHhSgU5JiL9yNPGv9AUNc+cIhPCZiSHRZQhGAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5i8zd65;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D53606A31D;
	Mon, 14 Dec 2026 03:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5i8zd65
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDAC91F00936;
	Mon, 14 Dec 2026 03:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797218666;
	bh=PmtqxiseqmIeD0c8dJC5qWH0e3p61ID8sewRcUPFZC0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N5i8zd658R0s+bp9C4SESL199/4ijLBdhEmYuFwxPiWx/u4ZAiGhBnPFP7WSvRjkK
	 mkTMABvEHK4F8ecHA6BYGs/vPMO9FOW/ca71sBr54FWriJlRJtvye/3N3OEcngoj1o
	 eIcS6e+MBuaNQg71T/io0ygImYj/MfTJtPMLA0EQzzglbjbtoFzaKGZTQjeTztyPl7
	 9vLUBcWv2XSeijyHzGPmKctuGQNRD4u7sPCNeOTmzB6mO35reQFqXVcMEWlOAhn+I6
	 2y+vHdEV0fessJwQJXIxKGcJ1Bv6010nm4fSh4/ErZQT3HGPaD0J/jaPV+370maEVx
	 i2BNJNtlnZuaw==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Henrik Rydberg <rydberg@bitmath.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Rob Herring <robh@kernel.org>,
	David Heidelberg <david@ixit.cz>
Cc: Petr Hodina <petr.hodina@protonmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	phone-devel@vger.kernel.org,
	Marco Mattiolo <marco.mattiolo@hotmail.it>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v10 0/2] Input: support for STM FTS5
Date: Sun, 13 Dec 2026 21:24:21 -0600
Message-ID: <179721856151.1331308.17075928458582603839.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210-stmfts5-v10-0-e3b112c55617@ixit.cz>
References: <20261210-stmfts5-v10-0-e3b112c55617@ixit.cz>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Thu, 10 Dec 2026 00:07:22 +0100, David Heidelberg wrote:
> Note: v10 sent to prevent imediate changes due to Pixel 3 XL touchscreen
> upstreaming, so let's do the pin grouping here.
> 
> Used on various phones. Minimal viable driver.
> 
> Includes device-tree enabling touchscreen on Pixel 3.
> Also, tested on Xiaomi Mi 8 (device-tree is not yet inside the mainline).
> 
> [...]

Applied, thanks!

[1/2] arm64: dts: qcom: sdm845-google: Group touchscreen pins, add mode-switch pin
      commit: 457855803966543b2fa0d6407e87df50820ec572

Will pick patch on the other side of the merge window, since we're so close to
the merge window and patch 2 requires the fresh release of dtschema.

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
