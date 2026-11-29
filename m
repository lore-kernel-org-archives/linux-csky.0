Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924999;
	b=uJSPbDPFzkq4jlRS2LlXUWBWDUMKQPZG32ShoTIGxVXOimq8F6LST7nWFS4nWi7xqIE0
	 kaEvMuoQXOXdEEeC/PWe0+f4I7H7OAIEfSQKs0wfTNknRtAtY39HUM3Cu15IXKTGIayTS
	 niqW++/yBY5JkBU/KgkBnTqDWDMR94Ogubla0EvN5QeeDcoCQm8vmtSJeY/aVpA38/63Y
	 2BZRCwIRY/H6d6cEX+pPr1hkm9S7TLGf+QUF/Ma5gQYhZCBNGFEhNMLgUdv4HG19PzLUs
	 1jVnu1X9UCTNf8/U+v8Jg2n7qtCF2yUD7/hIvujXvUQPqJGGqfq6io/Y6TtonudNvIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QBBONuKmIi9mZL0WHBMA7Pn9M8mbCoPWFhCSTMJ/4xA=;
	b=z9e/SvAgRWaVs0jVdmyD5rkePoweOOKyc7/zcSu1/XwZb54wy3by7uY4B4FQZT05NeXn
	 OZdTQV+kaS0tlH98Ibdf5RqGN0COADZ7tfa1gjuFhssDVE9RM/Jc68Hp8oecSm6qO/19u
	 Flay8TPFpdgKlTl3O+k9usFS0h+oI8frvP329INDw58ZT0c5GrEGegNNEiUVHPZgU3wuh
	 R4CG0VndFdBmubVceDMOGhB/A86RoJuE749cMS+CfOM3xUSDnLz7h6CzyF8O4vqsB9R52
	 8mTJhF5DhrPQOxiRE7jHKO+mnNbtN0CsRiZg6YG9rNz0r+212mutPJ37WLgJH2GyyHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XblnL26g;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008CE606A326
	for <linux-csky@vger.kernel.org>; Sun, 29 Nov 2026 04:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 008CE606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XblnL26g
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso4164260a91.1
        for <linux-csky@vger.kernel.org>; Sat, 28 Nov 2026 20:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924998; x=1796529798; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QBBONuKmIi9mZL0WHBMA7Pn9M8mbCoPWFhCSTMJ/4xA=;
        b=XblnL26gZ0x5sKmxmB22h4RsYVxJ3bhx9pMw0VoQaBQvAsA0TZqTfHHzW3QcBC+LJZ
         1TIFcXGCIYmwaTK8HLj101kNgw8cy1xRjiIluMQxJo0x26D66LNu8JtgKgQ8zCzK0H19
         VJdkLlh/TWrRgro7XvA0E+3Nm+DD5MVdw1Ml1jZtJPu39y3VUHvJTutzfFYdFj/WNgty
         rtFTcs52rJvMU2V8b3WAqVBoH4VT3gkIu5YvFiXkmIfT3f9spTl1VDQnuWBR2qdxjQp+
         y872ZKWROLzOg3hS4e4k96V9oJyLEsWuCCFGGRgtE8ggb3WLpWKADTkKY7rIBasA1pcv
         QMqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924998; x=1796529798;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBBONuKmIi9mZL0WHBMA7Pn9M8mbCoPWFhCSTMJ/4xA=;
        b=jY8ZzlcUglKDyGhEFhW98qu8hY3xtvjH7cRqCO8pwlH2o8yKg+8jttDtJ/AWFZeTHP
         MahhwsOcIK37ZQ2HW1ak3PlVc1gsKty4NMCYdBNnJWcd3mv1S7BJ1GIYY6CqcRsEI3K4
         18HtVlxguUwwEaoG/FyZvoSpHM692gS74HghaTJW+tqWy2qi7vulCkq1bwezw8bu3O+I
         uJtAiF6ht63LVO2peXy2ZXQ7BAIRROc6Fe+6flaxa36WBkrsOZxnycJtu6TS4tsa4CDG
         yJBnyx5ghcx2GPDp947M0h6N/3BpMIUHhFEWcabNv1X+T4L5fGSRMTgVde6MV1ueAk6r
         4Wzw==
X-Forwarded-Encrypted: i=1; AL+hErHkk4pikmPpvNURmQ5MYBR0Ae2ZLkTHiEG5wfn+TSxsr6/qDnPmsetPdfzG/wg+9grno4E4U3Eahf8s@vger.kernel.org
X-Gm-Message-State: APuU4Z/+Bswe/eoVIBp12X37TLFx5M8r2e2O7iGjI5VBxrrhcTUOCqbY
	kK5Lrl4n/t/ki2JwxtO+OjT5RQMRHu6jzjPkZstRcOzHZxgq2DLg8byE
X-Gm-Gg: AZFdTZfSsv7Qpf+H0jpo/z+xYoDQAHXZE1JaKavzqejUgcpiPiP8pmqJhPR14vG2UcU
	6KjSKUHHplpej7XtUJWf+8eTXzwuEJmp//u/RmTY0Gv9/2heTp0I8/6rj4z2KIiAW7RVGJn9l13
	Z2zAmD4z6KYXN35VQMwiOAm5XyaXUHUQN/UW3zQ+JFjNr0zJwT39im2oPyXIp5ziGtrf5uoIWjg
	tX2bw5nk1pdFnYTbWPS4FEjHD9yTrdte4HNo/xjv95QlYB3BlQbx2qB8UUTnTDsewp7GNYyfEJU
	K7qJZro6opFwNJiHi1V0VlokWiDGO0t5Lp0C6N2WfrLwDdGR69kj57OPzG6QVc0G4R8MhVwSXdd
	d05xzkeZT6g2aIImuZnq4x05zVwjE3wZc3tK+TDghTR3WL4fg22jZRt/2bikT+2Jbc4os1XhCkd
	8f4vD+P9+WXfsdXGJymoxf2rVpfHx/evZwhB6Edn2TApDxppwTh4tViCjzbYLd+bmReY5DYb9rV
	kAiPgM4ZPMCTqpeQPdBpKDVYJKX+S9qWGXmcJAqm3jMw+fhDz3d1Nv9LZ66u9hFtJD+oK24hiqs
	AneCrXsywp3qwaUX8DEx00fFyW4=
X-Received: by 2002:a17:90b:5543:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b41c8dd197mr28700632a91.11.1795924998271;
        Sat, 28 Nov 2026 20:03:18 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm30085660a91.5.2026.11.28.20.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:03:17 -0800 (PST)
Date: Sun, 29 Nov 2026 12:03:06 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: "GUO Ren (XuanTie)" <guoren@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Inochi Amaoto <inochiama@gmail.com>, 
	Samuel Holland <samuel.holland@sifive.com>, Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Chen Wang <chen.wang@linux.dev>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-csky@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
Message-ID: <awujpqBwzap2_nF4@inochi.infowork>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-sswi-v1-2-003d9b8b9588@kernel.org>

On Sun, Nov 29, 2026 at 03:25:21AM +0000, GUO Ren (XuanTie) wrote:
> Add the "csky,c900-aclint-sswi" compatible for the XuanTie C9XX SSWI
> device. The "thead,c900-aclint-sswi" compatible is deprecated.
> 
> Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
> ---
>  .../bindings/interrupt-controller/thead,c900-aclint-sswi.yaml         | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> index 0b34ed5b4639..edaf3af49912 100644
> --- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> +++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> @@ -18,13 +18,15 @@ description:
>  
>    Following variants of the SSWI ACLINT supported, using dedicated
>    compatible string
> -  - THEAD C900
> +  - THEAD C900 (deprecated)
>    - MIPS P8700
> +  - C-SKY C900
>  
>  properties:
>    compatible:
>      oneOf:
>        - enum:
> +          - csky,c900-aclint-sswi
>            - mips,p8700-aclint-sswi
>            - spacemit,k3-aclint-sswi
>        - items:
> 
> -- 
> 2.43.0
> 

Hi Guo, 

Since T-HEAD C900 is marked as deprecated, is it better to also mark the
compatible thead,c900-aclint-sswi as deprecated.

Regards,
Inochi

