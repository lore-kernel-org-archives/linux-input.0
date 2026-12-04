Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416313;
	b=dObGP7rmWHxqRm1GakIkuz5pV7j8tU5fUbQg8Sf6y1WQRhdIfXwEVrzJywyXO/eWbFcI
	 9VIYFF+Erxo7xDMxVYtkgPIPVRMDG4AWY96q7cwwx5Gvn+mf4LMQj78kQMPO/++CXCwrx
	 3jWK12jj9Fwe9E2xeo7HaYxvhaHRBHCufOF8tw1ZqSZgi3c9tH/A219Sbtgq/24Uk8Sh2
	 HtCx/RQ9fQGLYLBJXlkXS9+stKXpE/gH0tp4QrhPQOrZMK7cRcVbiqDoJ+EeTmMxRdI39
	 xa7inT9aPV43LQe5E03j8Eiuy61Y4hvrslG1xQ055vV3M56sqQnFCUzimVDgKSuZZHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416313;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wLkabxXfAEtamu4dNQIvlThslk5UmX2JXuNFzZc+yso=;
	b=Brdh4Dr8u6TZpzs6b2IVTv+tyse11b2/Cb66N1MuEUcyGIJdOWmJ+E0AgBr/AN2bciSm
	 /rwU7vAde/0pYW+cN/tn02rjnLxpd2xR8MDTD2OSC/Xwv0VsEMmDGhwmqZrud/XKa6sbq
	 MbCV+Fpa+knyZwTuyp4W1NaiuPYpavCgvVHcD9kqhOBEmAG/xOg/NBOjRD/9eFBMKCk4l
	 Rn2PLR5JUlcGU5uyNRtouRX8UKwuGzkq+k9caygTpgpwxjAP1xHuIBLerFnsditqwlKHS
	 lmJm75MG4JHyE8MyuDrrmGqq/hYZxaqY7zlYu9cSUHH5CTbP3zIpoYbslxcvXkuU5Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9K1xMP9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267A5606A322;
	Fri,  4 Dec 2026 20:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9K1xMP9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F22E1F00A06;
	Fri,  4 Dec 2026 20:31:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416312;
	bh=wLkabxXfAEtamu4dNQIvlThslk5UmX2JXuNFzZc+yso=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y9K1xMP9NBArCsscyZ2OUPj7PGcVud2l/fT8JkwxCoPPOSN759tZQmAkRfQyRiF41
	 yv4vj4VbJJ05X0yH5DOGqhHbuxatylSr5B8tNIn9bDkvW4uDMkhQHY8N+DGS9cyrW8
	 ZRqzhmYwqhVL9Vh/CL/aGWY/dQOvknReoKTKTgi26qzBia5jbRLk0vfkxOAqecIsSB
	 5IqndT7O+9ZTYlcb9dRtZbBbrFz7bVjMNw0Tq1aiW1+kizRpoOoJPKnVaacMu0R+db
	 /KgdgmlXE5f2msqIRBZWUQCkTGH3l8bNjzj3SbRqofSR7wrMd3F387Bvamwl3eExMu
	 5cJrSXNhyG3Vg==
Date: Fri, 4 Dec 2026 14:31:51 -0600
From: Rob Herring <robh@kernel.org>
To: EMCP333 <emcp@enser.io>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Matthias Schiffer <matthias.schiffer@ew.tq-group.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Casey Connolly <casey.connolly@linaro.org>,
	linux-input@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: input: syna,rmi4: Document wakeup-source
Message-ID: <20261204203151.GA1173595-robh@kernel.org>
References: <20261122-b4-rmi4-wakeup-v1-0-1b662be4a9d6@enser.io>
 <20261122-b4-rmi4-wakeup-v1-1-1b662be4a9d6@enser.io>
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
In-Reply-To: <20261122-b4-rmi4-wakeup-v1-1-1b662be4a9d6@enser.io>

On Sun, Nov 22, 2026 at 05:13:50AM +0000, EMCP333 wrote:
> The I2C core already turns a "wakeup-source" property into a
> wakeup-capable device: of_i2c_get_board_info() sets I2C_CLIENT_WAKE and
> i2c_device_probe() then calls device_init_wakeup() and
> dev_pm_set_wake_irq(). rmi_driver additionally arms the attention IRQ
> with enable_irq_wake() in rmi_disable_irq() when device_may_wakeup() is
> true.

What Linux does isn't really relevant to the binding.

> 
> The binding does not list the property, so a board that sets it fails
> dtbs_check:
> 
>   sdm845-oneplus-fajita.dtb: synaptics-rmi4-i2c@20 (syna,rmi4-s3706b):
>     Unevaluated properties are not allowed ('wakeup-source' was unexpected)
> 
> Allow it.

Why is allowing the correct thing? That's what the commit message should 
say. That boils down to the synaptics device is capable of waking up a 
sleeping system by ??? (touch event or ...).

> 
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.
> 
> Signed-off-by: EMCP333 <emcp@enser.io>

Need a name here.

Rob
