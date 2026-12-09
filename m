Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796857647;
	b=jyghvGBnn+4SfAi2nqBX8LqNV+a62NLG2XIc7prGQvNk+R/5WiK2I5NMwTihTsM/b/pW
	 JrQ241ZuTFL+LJ29Wwmk7sxi1y4HMhK5AR9WvglznopZhunfEBZfeibfvYR1dPHZ9zT4x
	 3gks5Qgf1yUMo2tLNBGmcSxiUD8F4rf7dovsXQhtv0UhQOfhFjSAUjuqPRidb/Rx/FIgo
	 ffkGxuBiFuzNXOt2yIXo6oe4VTqHC7G/sfyBgG7mTQC5MQStiKt+UEyQFrAlUMO+At1ak
	 E6tA9H41weC2ilNTlaIH97aG+wWPMeKKTRra0s3rmf6kT9a0DIJYaCe9HD+1y12IQiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857647;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Bk4JllKOXpVrX+Nu7U6igDVU9H4DzvxMbC5oifSWVMQ=;
	b=Av8UydoWtLltGF2y/cqKDitDz6hdcUcAa1Itw+cE1eRW6gfQQ2cPS5wl7O/Z39cqOt3L
	 CNoj+0QJvfLNeIkAG0xCcL9M5jVbndxBUE+cmcg1krqPArZzPseeIDXJhw3pYnp6OUNXx
	 0arPgzeLuBF69H/jDUvyBrN7CzeCvHZiM3kZ40elBl8jsY7cbYnKEfGRqaSgruyyCH1BE
	 jp5MZHOehckjG0rf2X4hOAtKE/l6sn6M9+1KcNueqBSb2KEzl/GbwuUwr34nYFsqSUpo6
	 6RuwjzjP/gMgOAqZHWgGftLBrapP+b4fPqLpEqJU6dg4z6nC5tzVlDp6oFYenXwATxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1MJ4mP2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587CE606A32F;
	Wed,  9 Dec 2026 23:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1MJ4mP2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796857647;
	b=ycJsFVHTX3lYoMo9UhoV/ddcDuROVoqOcjr0wLd6QZ+NvkXFGJniKXQc5M7zUYreKz3x
	 4J9nVs2uXCoFG5iAqwZwTey6XX6tV+VYhMjT1hZs/dhWqHgJyrYiWvdYcGHjBXugOdg5X
	 abkCz/OHA3DXTjiZ8v4MfDqI7GyDBEaYTJVJszjyAYx9BFpYU+ic+wa5DYvNM9g6n2/Fl
	 ieccYByOWnQCGdNuk6Em2cv1SDi2I9JL6NyJCefJGPByQc8KWEYMkD0tPtuYZIe/NZbPg
	 TcZBfvkwwUdrfmqdU1Z+eORh4Dvf8qyAJqJuXA/crTHdX28nq24YLVBdwtLGkkntz+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796857647;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Bk4JllKOXpVrX+Nu7U6igDVU9H4DzvxMbC5oifSWVMQ=;
	b=UwjR+vhScgDP7ijG5bXEKPV1va2hvbPUxDo6a/H6l6ciYYqeId8/WxkK1Yjtjn2lqk8S
	 BgdOMmwpgOiC0DZIbOE9qTGDZU6+ZTSVsLIV8EscCuYfLZ3Yx9nhjz+WRdzWrqADIjpFd
	 yz2H6sYfLgxEtS+KQzwBKU6HnM70x5bA4w+cHlmhdG4MhTAZqTTfw8GbE6fzN14qH91O/
	 /v9pQEZvNbaOMoVimam7B2u7JbNzgSfJoBljIgffDGHgB21af0k7mTGjXDTBDvbbRJ+W/
	 ch9jWZmuqvAu/8wM3RJahmI8rYAGdEpMbbDsAKgJtoGy6FMSFJFD2YLRWVtHctzrWHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2F15E1F00936;
	Wed,  9 Dec 2026 23:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857647;
	bh=Bk4JllKOXpVrX+Nu7U6igDVU9H4DzvxMbC5oifSWVMQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=C1MJ4mP2k8ubjvrmvAGBW1z2Fn3Xgv3zw2wXeie7Vzn08i1QiZWOweQLzo471W3wF
	 cGmOBkDnlHQc0kQq8fWO/6u6ViCscSkAhP4rf3akIjkk2RY8OPeYofWuO8ckdRBb+X
	 +cmYi13a3OyVyrrbf6L+0lxt39T3qxqYIjbfs1pZyqJSVtmpnog9rKbexCaHbIeYf2
	 /NseYQQsX3XPZhxDqHSQV9bA2BHjof5tMR0t5+AERCqiUWRm1KK89Nq930VRXywGu/
	 zMmsE5B/LaMN0NTofNRzl6jedra1DinUukABv8M2g/GGPT6X+gMMrEL6KG32KQWk+8
	 SheAhczZnYYGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85B7951C4F;
	Wed,  9 Dec 2026 23:07:25 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Subject: [PATCH v10 0/2] Input: support for STM FTS5
Date: Thu, 10 Dec 2026 00:07:22 +0100
Message-Id: <20261210-stmfts5-v10-0-e3b112c55617@ixit.cz>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/13Qy07DMBAF0F9BXmM0M36MzYr/QCziF/WCFiVRV
 Kj67zhFqpMuZ+xzNboXMeWx5km8Pl3EmJc61dOxDQjPTyIehuNnljW1hSAgC4RaTvNXmScjg2a
 FWEJiRaL9/h5zqedb1PtHmw91mk/jzy15wXX7n6EA7xkLSpBEURsX/BCte6vnOr/EX7EmLLRRa
 LqiphhCdCpnbzzulepKg+pKNWXSwNbFkggelN4q35VuyuqSbXviFMxema4cQlemKYisOHnynu1
 e2a482K7seiGUUOxQHONDG7xV3BU3pQejlMOYQD0ot1G06dCtF5ZYtM8UnSl75e8KkTYdeolSD
 YE0x6QoQlfX6/UPDD1SNE0CAAA=
X-Change-ID: 20260214-stmfts5-b47311fbd732
To: Abel Vesa <abelvesa@kernel.org>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Bjorn Andersson <andersson@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Henrik Rydberg <rydberg@bitmath.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, Rob Herring <robh@kernel.org>
Cc: Petr Hodina <petr.hodina@protonmail.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, 
 Marco Mattiolo <marco.mattiolo@hotmail.it>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5301; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=TAhjP+RD0gcTdQyOTe1nJN/60tHNsqoXqUvAI+yTG5U=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGd8sVrulKhupqDShEO/yG0ghwbYYZLuw/3jpD
 90enu1g7YWJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxnfLAAKCRBgAj/E00kg
 cp8DEACHUcxp04FNRsDVrXLM1IwBexMrVYhYMVCPB6YAaraeBXpiMFSj37YkJelXIzuEwskL33V
 M+IzVX1EdZYU09C9veDCbTm+RhML6Sp0ZNvN9j0ajRxwxNr6qZgybqgwOW/Y+n5il3lvHZek9hh
 xpvuz8AlPaJIvAJAx43utyEzWt48UyUKkfogOnrm5ok1LI+13t7pml5mrJizGFAx6OxtW08LoRL
 4X1nf8voFnJdX1dzhPdKFioFq3iQGQY1jeB9r2UOiHzH2cJtmBBWLY1xgWko9Yj+rM9qXeenPpi
 LQC7GZc/xgsYvgO8XwACV0ckGab3cAauxDO/Oz+uzldM7CtR2QoyYOC2boU/1sxx+rMY2cHTWMA
 DBaGPe8VrkRPc7aEFRFM6B56Ccg+pIWzxLDKWqlLk/an9xtMuu8uOJ35LmlIK5eDGktchy7wK/T
 8OSPiJ7ebXT+nFxBbl17lLZax/AURiz7mAm3wnNyN20msyu2/fIJC4SldFTTHn4uZ9E6jPQIk0K
 Z8UA/BwZMKY75PuUnN7m90v/87+7xbFPZY7hIPN/m7KTn3UhczafFqJtKuL2JY9o0p2ylCmlUol
 SZ213M2OZpWr+uB3Bbjqcfj+Z2ddJw1w9akW5019UEkFKVOeQEDNZBH3xbJuJt6xQO6qAbkWPaT
 OJnN3yS07OAXe9g==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

Note: v10 sent to prevent imediate changes due to Pixel 3 XL touchscreen
upstreaming, so let's do the pin grouping here.

Used on various phones. Minimal viable driver.

Includes device-tree enabling touchscreen on Pixel 3.
Also, tested on Xiaomi Mi 8 (device-tree is not yet inside the mainline).

What is missing:
 - switching between AP and SLPI mode (to be able to wake up phone by touch)
 - firmware loading
 - anything above basic touch

Signed-off-by: David Heidelberg <david@ixit.cz>
---
Changes in v10:
- Imported Marco's patch to group the pins, so we don't change it just
  after merging with Pixel 3 XL touchscreen support.
  In the stmfts5 node changed the pinctrl to the group pin.
- Rebased against next-20261208.
- Link to v9: https://patch.msgid.link/20261123-stmfts5-v9-1-3ab247cd32c0@ixit.cz

Changes in v9:
- Only Device-tree patch remains, rebased against next-20261120.
- Link to v8: https://patch.msgid.link/20260925-stmfts5-v8-0-0fcf49e2c85f@ixit.cz

Changes in v8:
- Split DT binding example changes into own commit (Krzysztof, Dmitry)
- Refectored the stmfts_power_on fix. (Dmitry)
- Added ABS_MT_TOOL_TYPE. (Dmitry, Sashiko)
- Link to v7: https://patch.msgid.link/20260907-stmfts5-v7-0-4a53381cd038@ixit.cz

Changes in v7:
- Added 'Input: stmfts - wait for controller ready after reset',
  the waiting is done for both FTS4 and FTS5, similarly to the
  downstream driver. Should improve reliability everywhere.
- Link to v6: https://patch.msgid.link/20260906-stmfts5-v6-0-50fbf6af8718@ixit.cz

Changes in v6:
- Enable only the multi-touch scan on FTS5 sense-on (0xff was wrong,
  only 0x01 is needed. This broke Xiaomi Mi 8 toucschreen).
- Fixed Y-coordinate comments. (Dmitry)
- Corrected event[0] parsing. (Dmitry)
- Dropped checking < 0 on unsigned area. (Dmitry)
- Dropped unnecessary i2c writes after reset. Verified against
  downstream driver. (Dmitry, Sashiko)
- Added pieces for supporting non-OF integration. (Sashiko)
- Shared input open/close into one impl. (Dmitry).
- Link to v5: https://patch.msgid.link/20260810-stmfts5-v5-0-0c737d929976@ixit.cz

Changes in v5:
- 3.3V is analog, 1.8V is digital supply. Fix that.
- Name the error variables "err" (Dmitry)
- Use scoped_guard() for ->running, and only set it once the scan
  mode has actually been enabled. (Dmitry)
- Use i2c_master_send() instead of open-coding a single-message
  i2c_transfer(). (Dmitry)
- Drivers may report coordinates outside the declared min/max, so
  remove the clamping. (Dmitry)
- BTN_TOUCH and INPUT_PROP_DIRECT are already set up by
  input_mt_init_slots(..., INPUT_MT_DIRECT). (Dmitry)
- Let the input core track contacts: drop the touch_id/stylus_id
  bitmaps and the hand-rolled BTN_TOUCH reporting, and sync the frame
  once per interrupt with input_mt_sync_frame() instead of calling
  input_sync() per contact event. The controller pushes contacts one
  by one into the event FIFO and only resends the ones that changed,
  so INPUT_MT_DROP_UNUSED is wrong here and is dropped as well. (Dmitry)
- Restore the FTS4 interrupts accidentally dropped by introduction of
  FTS5.
- mode-switch-gpios isn't required with stmfts5. Some designs, such as
  Xiaomi Mi 8, has no such GPIO connected and is limited to AP mode.
- Nit: updated example to use interrupts-extended.
- Nit: (maximum x/y coordinate reported + 1), corrected example.
- Link to v4: https://lore.kernel.org/r/20260409-stmfts5-v4-0-64fe62027db5@ixit.cz

Changes in v4:
- Wrap everything below enabling the supplies into stmfts_configure()
  to avoid bunch of gotos to power off on error (Dmitry T.)
- Finished chip specific ops and removed is_fts5. (Dmitry T.)
- Link to v3: https://lore.kernel.org/r/20260403-stmfts5-v3-0-5da768cfd201@ixit.cz

Changes in v3:
- s/touchscreen_pins/touchscreen_irq_n. (Konrad)
- Use interrupts-extended. (Konrad)
- Fixed rebase conflict against 8665ceb926ec ("Input: stmfts - use guard notation when acquiring mutex")
- Rename switch-gpios to mode-switch-gpios.
- Do not define properties in if:then: branches. (Krzysztof)
- Link to v2: https://lore.kernel.org/r/20260315-stmfts5-v2-0-70bc83ee9591@ixit.cz

Changes in v2:
- Fix typo in the binding s/switch-gpio/switch-gpios/.
- Deduplacate allOf. (Rob yamllint)
- Add missing S-off-by. (Dmitry B.)
- Dropped irq-gpios as it's not needed. (Konrad)
- Correct x and y touchscreen area size. (Konrad)
- Correct reset introduction commit description. (Krzysztof)
- Partially implemented chip specific ops. (Dmitry T.)
- Separeted license naming cleanup into separate commit (Dmitry T.)
- Link to v1: https://lore.kernel.org/r/20260301-stmfts5-v1-0-22c458b9ac68@ixit.cz

---
Marco Mattiolo (1):
      arm64: dts: qcom: sdm845-google: Group touchscreen pins, add mode-switch pin

Petr Hodina (1):
      arm64: dts: qcom: sdm845-google: Add STM FTS touchscreen support

 .../arm64/boot/dts/qcom/sdm845-google-blueline.dts | 19 ++++++++++++-
 arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi | 31 ++++++++++++++--------
 2 files changed, 38 insertions(+), 12 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20260214-stmfts5-b47311fbd732

Best regards,
--  
David Heidelberg <david@ixit.cz>


