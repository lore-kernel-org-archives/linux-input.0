Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.85.9.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257894;
	b=uhRpLd9JhAc9XWvZ31BisGsyrWNmJ/kuYM4VfyTbc8XQ3QBl73wVf1rCJMzzo0EFJ3tR
	 5pbg1HD3K0qYzuoe5Sa1yww4MAczOPGY5tUe7UdjMAXsWCjtqB3LRD2FcK76mxb4x8z+Q
	 3kSD9JE6PEH6WOPTW5pmCX/ixHyFxpKOI+r//rFpZKWm3XlHLuVf4zUbI8ov92QpO9X2d
	 eu9OHhthpMXY7f27saD5ZgX4pRzC8Jmd0hYtL3vbODcdFifjjvJbapYaHDev6aj5G1dYl
	 85gb+obo07j0d6WuCfpRRN+kGS4Wx9PIjXY7DNVuJtagW58fOnVbBvrCC75LF6RzeUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257894;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mime-Autoconverted;
	bh=H39+s0+q49TIr6TV2U4mAfCz5o4nIFAIpP78mSBc0Xw=;
	b=NgqZww8smSi6/n7tDXIfzq+o8g38XrqB4j/7qyMF3zgPdpDR7CXuZamo3h1iSES0Hd8l
	 qZCVbpeMLJ+COPkBazMkI/D+mc6L4m/ydEau5EhhWPjVzZhKK3eUnve1XQRYxisa/qicy
	 BgVCVZjITmdW4RBC8ySTTK1ryOyUZ7yqj04MA46YFcyRQ9Tp4KFHeM1010vepm6GvwtoK
	 6mXEYvQN+HJjYMzHH4WaoOVyQF/NfF16YD3DStIWzxjzyXektN8ieNiIf4kBADzrgKuhv
	 L8vv8eI9h76scE4jckRzXZ8HH3AVSFGqlTvcgsvRg5J5p5ofPhiAzm2ZqPfUs4FhvTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=irl.hu;
	spf=pass smtp.mailfrom=irl.hu;
	arc=none smtp.remote-ip=95.85.9.111
Received: from irl.hu (irl.hu [95.85.9.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 15DC5606A682;
	Mon, 14 Dec 2026 14:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15DC5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=irl.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=irl.hu
Received: from fedori.lan (51b68ac1.dsl.pool.telekom.hu [::ffff:81.182.138.193])
  (AUTH: PLAIN soyer@irl.hu, SSL: TLS1.3,256bits,ECDHE_RSA_AES_256_GCM_SHA384)
  by irl.hu with ESMTPSA
  id 00000000000A0087.000000006B1FFA9D.0001E91F; Mon, 14 Dec 2026 15:18:05 +0100
From: Gergo Koteles <soyer@irl.hu>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
  Rob Herring <robh@kernel.org>,
  Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>,
  Bjorn Andersson <andersson@kernel.org>,
  Konrad Dybcio <konradybcio@kernel.org>,
  Arnd Bergmann <arnd@arndb.de>, Gergo Koteles <soyer@irl.hu>,
  Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
  linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
  phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht
Subject: [PATCH v3 RESEND 0/3] AW86224 haptic driver
Date: Mon, 14 Dec 2026 15:17:39 +0100
Message-ID: <cover.1797256849.git.soyer@irl.hu>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Mime-Autoconverted: from 8bit to 7bit by courier 1.0

Hi,

This series enables the haptics of the Motorola Edge 30.

The first patch adds the binding documentation for the AW86224, which is 
compatible with the AW86927 haptic driver.

The second one contains the driver. The AW86224 differs from the AW86927 
in many respects, so writing a new driver seemed the simpler approach.

The third one enables it in the sm7325-motorola-dubai-common DTS.

I removed Enrico from the v2 recipient list because his email address is
not working.

Sashiko found a bug in the 3rd patch, which was fixed in v3.

Link to v3:
https://lore.kernel.org/all/cover.1793308351.git.soyer@irl.hu/

Link to v2:
https://lore.kernel.org/all/cover.1793218514.git.soyer@irl.hu/

Link to v1:
https://lore.kernel.org/all/cover.1793135056.git.soyer@irl.hu/

Gergo Koteles (3):
  dt-bindings: input: Add compatibility for Awinic AW86224
  Input: aw86224 - add driver for Awinic AW86224
  arm64: dts: qcom: sm7325-motorola-dubai: Add vibrator support

 .../bindings/input/awinic,aw86927.yaml        |   4 +-
 .../qcom/sm7325-motorola-dubai-common.dtsi    |  11 +
 drivers/input/misc/Kconfig                    |  12 +
 drivers/input/misc/Makefile                   |   1 +
 drivers/input/misc/aw86224.c                  | 582 ++++++++++++++++++
 5 files changed, 609 insertions(+), 1 deletion(-)
 create mode 100644 drivers/input/misc/aw86224.c

-- 
2.56.1

