Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795922790;
	b=R22dt6mKRXb/Ai2HuzENmTCw17mgPk9HZY4pPWXbmHdMITM57e4EC2GGnSefaWoKWYs+
	 7aMcGoYhHysyZz04mnxeoWqP+RLV+me6NPZAN0xNM1JT1Rr0+/FsXeoyTZK/cYG9b64QS
	 KPrKEYOoGd9ChMvGZjU2nJHoVj6gUBmBovgWpg5lWbERKYdD9vgeUeKYiqE0eNCq7K1l7
	 u9CnmgOERsM2loE3IHEa3Ru0gOnzjOdSq6uVumHskfS8GFIcXY5ZQgSoWe7cKUejhVOMv
	 WJzV4MrNK+nzf4tr+Yh+8pFkslfJOWy7EdC4hluvj+yeqbysBr8kNlIPu/D9ZhAJxHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795922790;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=HvrOLubIg24+B4U8zjmC3NgmgiJT7Ze0LL2FU5X38Bs=;
	b=ne+uVrHTvxCxxnc9q72szBa4HwQzGUPzKbjLajIF9h+OJVFQpSJ5tJfGTlHikQAgs4ex
	 6/Ptgo5A4aXZWmO4q0eOMSNIg+SatwtJtUlnQZ8vW3KiZa6ygeDhkXT7QbCI5fDB17SBu
	 wdC5+L/yAlSJHy+6QB/xmEz/CMPvSW4j5ZcU9waN01J+NdflxkrtxrxgGx1HgLJEv74A/
	 V6xJ0ZeF+GQSMZAzMCTNhXx/HPU3nTQkW6fVKllJdA3powgildVsjllWE8O1rgggb1Afk
	 UMhyPrZyt9is/dtR8bypPrGeWBTKQN17Juj+96egbfnJTiOYpJOIHMR/xeK2t7+55Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLhyqXFK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC62606A31C;
	Sun, 29 Nov 2026 03:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLhyqXFK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9CED1F000C1;
	Sun, 29 Nov 2026 03:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795922790;
	bh=HvrOLubIg24+B4U8zjmC3NgmgiJT7Ze0LL2FU5X38Bs=;
	h=From:Subject:Date:To:Cc;
	b=KLhyqXFKrOhwWfxUz1kVn53ZIM/d8yg9c2NKWt0WGhIK9VRrXMob5oWUfF++IGdoS
	 ClZ9p8p6uuZDzse83Zyawjqp2h1anPWEvuiTQKadKS+vLJdLBR0JGsWTafQkfCZUUI
	 9e9de1USDERLOstwdhjhbqppn/FkiSd9CsygGprptwZNCLunLwylMJ02elbsQn+75E
	 UC7KAAmuLHMow/sHLBNXU/P3n8mpA7kPOG8NJcDYAvRC03u3MLD6G3+zDwMLZJKzqV
	 vmQITFJ1CEZJ7Gu+wTgj1kB75JCNORCIujEbop+3hkrVGFUzVhUCec1fFioTlxwq5r
	 ijKLR2O+5uhdw==
From: "GUO Ren (XuanTie)" <guoren@kernel.org>
Subject: [PATCH 0/3] irqchip/aclint-sswi: XuanTie C9XX generic probe and
 csky compatible
Date: Sun, 29 Nov 2026 03:25:19 +0000
Message-Id: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAB+bC2sC/y2MQQ7CIBAAv9LsWZKCQMGvmB6AXRSTtgqtmjT9u
 2g9TjIzKxTKiQqcmhUyPVNJ01iBHxoIVzdeiCWsDKIVmnNhWSmvxLQ8RsNRkms5VPWeKab3b3P
 udy6Lv1GYv+3fyPRY6n/eNfCuEAvTMKT51BjsIlljVNAiBuus8lEptOiFlGh1J5xxDgP02/YBI
 AFGmLQAAAA=
X-Change-ID: 20261129-sswi-643f81d4ea01
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@outlook.com>, 
 Inochi Amaoto <inochiama@gmail.com>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Chen Wang <chen.wang@linux.dev>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-csky@vger.kernel.org, 
 "GUO Ren (XuanTie)" <guoren@kernel.org>
X-Mailer: b4 0.16.0

This series cleans up the XuanTie C9XX support in the aclint-sswi
driver and adds the csky,c900-aclint-sswi compatible.

Patch 1 drops the XuanTie C9XX specific probe: its sxstatus.CLINTEE
check is redundant because the firmware (OpenSBI/zsbl) always sets
CLINTEE before exposing the SSWI device in the device tree, so the
generic probe can be used like the other vendors.

Patches 2 and 3 add the csky,c900-aclint-sswi compatible to the
binding and the driver; thead,c900-aclint-sswi is deprecated.

Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
---
GUO Ren (XuanTie) (3):
      irqchip/aclint-sswi: Use generic probe for the XuanTie C9XX variant
      dt-bindings: interrupt-controller: Add csky,c900-aclint-sswi compatible
      irqchip/aclint-sswi: Add csky,c900-aclint-sswi support

 .../thead,c900-aclint-sswi.yaml                    |  4 ++-
 drivers/irqchip/irq-aclint-sswi.c                  | 32 ++--------------------
 2 files changed, 5 insertions(+), 31 deletions(-)
---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20261129-sswi-643f81d4ea01

Best regards,
--  
GUO Ren (XuanTie) <guoren@kernel.org>

