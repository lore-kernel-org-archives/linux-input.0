Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659384;
	b=YJIYAGuBy1jH8K9I3pYaEgyCOZLiC9Ptb++9wxgAcZEwHl6lpIhH5Z8c07b79oyBby1Q
	 rlwL1l53pzJSyll4i3r3Ff6wH8Htn3gIc83wxp5ujViF8HtXOCa8B6AYKNXvhlCtJDk9r
	 kkrE3wQLEoXkSWiw0d1DW/RSU7/5fFy/KforXOFSVSYmMOXbxC1wZMP83CTIBNeIjcwYz
	 77SAMLVUsQnmKY95v8+bmljrwoKivkLlqP7G1kc3wOlU7nD8It2rd5MMsGvalCawRwPal
	 XHJJirIXJgTOs/XMSRVknGBrO/aXV5coKmE03brkzRrAAVJp3Q8hU5c8eyY7X5mzCmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659384;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Va9K27/8Q51vIkERDcQGgAFFQTA0theQir0E6UyMi3A=;
	b=KC4Bx77zNTIeDnE59azyTk/mKMeE0OtX2E9wFXQTpTetiF7KmaZxmLzXEhmRlR1TtqHr
	 4y10C7Pxw/OqoV1a/9SGAU/YjWQwXGXOutE61Hmnd8X0fJbxdc/P1t13irLxHlMy1GlWJ
	 N5iIcAJm1trd0sJpDyPzRaKqyIl16NbyhfkcjtS+R6Gy1yK1CEoo9jfYAs3q71emN2eo8
	 xK1KFTfTjDkAeeGU/kRL/30p+kcspR7V9El5RoYwc9e47QYD2b2xnWeRm8xHXb2Y9mMfV
	 yby0+77bFp14/WKd7iubV+NUne6RS0Sb8r2c4RDILMfotAjHOSvBzCI5H6bb+Oca0dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Mi4b/vc2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A4A606A31D;
	Mon,  7 Dec 2026 16:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mi4b/vc2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B71D1F00936;
	Mon,  7 Dec 2026 16:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659383;
	bh=Va9K27/8Q51vIkERDcQGgAFFQTA0theQir0E6UyMi3A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mi4b/vc2I07x00KcVbQoZQ9Vb0BtfJiGuZW/bn3coB04lr7dukKb4++9JEFM1fF8s
	 Wv28m4puNJ4iVxKzcdPpiWWIABQ/fC4hfkMUCQ0nYQNrpvqI0ioWg0IbH5ob9JtW+K
	 R0QWgIqjBMKTcDTKXO+fGlnB+CQtxGJDtn7V56RrhlIKpGvagQWL5R454/Qg7y2ZFE
	 zns4/iEOIn9gxAFdiA1vSqoNwvbEaHxlQqVvOmyNOQuQ5tb79OMTQdBVvQ4WPy6KfA
	 Q4naDA+aQ9LzOK/q+cJqi0kUi60ru36wuCW2e0qa712ASl8NVJDJ1lsFbY6hxRJKlx
	 o89xZ6daxDLuw==
Date: Mon, 7 Dec 2026 10:03:02 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Abdur Rofik <rofikcoga@gmail.com>
Cc: linux-input@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	phone-devel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 2/6] dt-bindings: display: panel: add LG SW43103
Message-ID: <179665938152.547981.4020113845402942821.robh@kernel.org>
References: <20261125032802.8460-1-rofikcoga@gmail.com>
 <20261125032802.8460-3-rofikcoga@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125032802.8460-3-rofikcoga@gmail.com>


On Wed, 25 Nov 2026 04:27:58 +0100, Abdur Rofik wrote:
> Document the SW43103 FHD+ AMOLED panel used by the LG V60. The panel
> uses DSI command mode with DSC and DCS backlight control.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  .../bindings/display/panel/lg,sw43103.yaml    | 67 +++++++++++++++++++
>  MAINTAINERS                                   |  5 ++
>  2 files changed, 72 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

