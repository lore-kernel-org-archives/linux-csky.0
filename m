Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014156;
	b=yppWWFrUca0jZQqW1ww6ZWr9RvqCtC0Owd8k8MSu9CBXFQE4Vrhp7q6C3pEBO5Fs6NXK
	 C6abx/TT8vf9VumHz4Rljxsp23+2QX9RHk8mEZ9YL31xmoJ171Ln5y1Ju9kk9e57Mdo6w
	 BZ2yGb2VgTspHRw36jFX39QPaqSeDlFTHp3s0Mpk7y7TiU93s6xbuEK5QF3uJeEPesgxP
	 b0wly4cNkP5mLmSSHOpkfrZ/lsIBDBS4VOsirN/guhMLL/1Ku9D9RHH1dV4vdXrbQF7md
	 Zt5X4hoetWj853DL0sAryW5EYcvTxN5k28VbQssO2hT/L1NFa4dqNcSReFWUqqMgM6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=tNCmmk/w/o+9V7fMvstgAguZqzpS+Cw95F9Yb6964LE=;
	b=aBh7S4MiaeTtKRQOIEdRubGXKW/P2wZFv61jlBjjQCAFcnEgT5DJq5GilJg+TVCU7Qay
	 jl7a6PQJ/G2PxhSSED6KJzlgQIAIT/Xfnu/OY7VJEzHH2T4spb08KuEtvfrekCnNQP+2t
	 MDfBcm/KLuzlb41QKQ1lQ3LJrwztjeqxPgT2pfrjBxGZn7JIqW5Ba/IA6TH9HLg4/xC8e
	 si3EN2n/7jka5eEa2x6AeuuiHCWA8ZcqfrqK5CDw+1PpdALMdM2eXFa4b8Vzmgut1UHbv
	 5PpuKqPX5kHL34kWUP/orwNkthFyvoYoVCHv2uddgnIQL6IUtOS1lDpE8TEv+qgjfHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEr+okc7;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23D6606A31C
	for <linux-csky@vger.kernel.org>; Mon, 30 Nov 2026 04:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D23D6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEr+okc7
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so7958499b3a.3
        for <linux-csky@vger.kernel.org>; Sun, 29 Nov 2026 20:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014155; x=1796618955; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tNCmmk/w/o+9V7fMvstgAguZqzpS+Cw95F9Yb6964LE=;
        b=aEr+okc7WQW4/fX1knlQiZ59caeT9eqw8BUGj50ljE0bp2VHOnHj1++UgazAmswIbG
         fy/dtoZ5jK8tSNILzYJR0zZRDvyVVGS2/VdU4BUgdVugxLei68+z4CICG6txIKPQwXpv
         2H15jK7+ErUc7adJqqEtxccH9N1nNRUP05wuNTYiYnq/WOvlRLsD23vg4CBxDmgYhBW+
         3V3GD6WEVhjGEcVZ+1/VMPCdkV9arNizYHWqwD0FpuZaoM9mtp0GF9ErgstsHKcMrxOP
         k3VxS10pszr1XN4WtOc+ld3h4KxQieUPlOJ1p8hDRM+FRFDSP6hS0IH/QTPJ4A3ug8Z2
         eyWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014155; x=1796618955;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tNCmmk/w/o+9V7fMvstgAguZqzpS+Cw95F9Yb6964LE=;
        b=da4nScqdnLULCzneqF6FerEp25ka9/nUs/6gOHRLTyEnO5mFM/Gz+QeCqT8g04T+lt
         sSTMd9U4ZI18atcnO00fUmcKBM8lsII/AYAk0Geq0Ad/G3mziCf5XHZS2otaYcXmNFHA
         GTmIugURXIvkDoBYKTqudHtiLUFBjzvduKYyEkwUdLOWKoQFBK6aZhlg+mVh94p3YmqI
         T2WCVt7jJgqFr4zYMlfyzaHn/ZLisagzVE/hgKjRy4OxSCG3eimDY8jri1C6GXkCweoA
         GZ4gPau4vvMQn+PTk/Jf3W3ygfTTAjMjJRT5af+WrOKxxShLpJDpXf//BenfRxoO/uVH
         SNcA==
X-Forwarded-Encrypted: i=1; AL+hErGz/vR8RyUctDxC681Sjq18LT0LCh3ORmzP3Qu2EvMl9W/+ZJ9qArawJkJ+WBnX59ShwgAZsfEdiKkY@vger.kernel.org
X-Gm-Message-State: APuU4Z9ehn7tN2TtGwMhfr1Vm4fh26DQY+wJDnAlrjQI6Ek35U6TEeoW
	HhDjy17AlI72XqbWV/PKqlXHHjBUgiDnDn5HSxB+JsgSMa2jacY23DA6
X-Gm-Gg: AZFdTZdzMw6Og33EM2gbz1V2999W4c/w45UsbA2V3R+OX5vrzaCduP7fRkEdlXoPWBB
	7WyakMWLJIHWDMpmJEVErWHIDxZCSqCwmVJuhStGrYtew3H3S7zTjYmJmZ2rl+dkzeEmHUglTBG
	VmMVT2u2OVz4IhkfmrWmbyk4hmlj+5/rp439RshWa+6J+wdrTB1/AalIsWvMZu1EXiGh5V2D+ux
	12U4fsnOPZid9YwUdmq12FrytmX3IbEAbrYM7OWZfc5/2pkSUZGrpylyFBoHydoUeOHBMZpA4LC
	2b1VdVsQxZBObh9FzoJoFhVbpbUf09RISMQjRtM7fDLEHW/dQeg+9sXwTZFBYBRQ4aDspSnIA0D
	uMWWTOgMGkJOcHENsUD9KcYlgOJyGi95Y6civhv9oIc9hhOfEd89iRM+Hd6nXBb0KL6Yc7+Wm7A
	9Ep0lZaWI8mE+7CzjbPP7De1bRtq4h5xwzW1Ar7KRgurm9qkQjJ201let8XqN5FDRK+82fun+Xd
	DIkxXkWVmAAhejqDaYvM7HAdXvAibha5AdXlhhI432b9TipcctnEMe+lgBcfxcz/xbA39TEWDfj
	ZLIcugluR7YkOB3/TL6R7Z+Zwkz6TdUkqhAFxp6xKbaxvHt8
X-Received: by 2002:a05:6a00:17a3:b0:8bb:1b05:dd39 with SMTP id d2e1a72fcca58-8c87bdb43aemr31657588b3a.11.1796014155089;
        Sun, 29 Nov 2026 20:49:15 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c219sm16981498b3a.18.2026.11.29.20.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:49:14 -0800 (PST)
Date: Mon, 30 Nov 2026 12:49:02 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Guo Ren <guoren@kernel.org>, Inochi Amaoto <inochiama@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Samuel Holland <samuel.holland@sifive.com>, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, Chen Wang <chen.wang@linux.dev>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-csky@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
Message-ID: <awz_5OWxt6tiblE7@inochi.infowork>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
 <awujpqBwzap2_nF4@inochi.infowork>
 <CAJF2gTQLnAkxB5nGn+69ZqqphCVgnRdofa99agonKWdkVs6nRw@mail.gmail.com>
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJF2gTQLnAkxB5nGn+69ZqqphCVgnRdofa99agonKWdkVs6nRw@mail.gmail.com>

On Mon, Nov 30, 2026 at 09:26:37AM +0800, Guo Ren wrote:
> On Sun, Nov 29, 2026 at 12:03 PM Inochi Amaoto <inochiama@gmail.com> wrote:
> >
> > On Sun, Nov 29, 2026 at 03:25:21AM +0000, GUO Ren (XuanTie) wrote:
> > > Add the "csky,c900-aclint-sswi" compatible for the XuanTie C9XX SSWI
> > > device. The "thead,c900-aclint-sswi" compatible is deprecated.
> > >
> > > Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
> > > ---
> > >  .../bindings/interrupt-controller/thead,c900-aclint-sswi.yaml         | 4 +++-
> > >  1 file changed, 3 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> > > index 0b34ed5b4639..edaf3af49912 100644
> > > --- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> > > +++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> > > @@ -18,13 +18,15 @@ description:
> > >
> > >    Following variants of the SSWI ACLINT supported, using dedicated
> > >    compatible string
> > > -  - THEAD C900
> > > +  - THEAD C900 (deprecated)
> > >    - MIPS P8700
> > > +  - C-SKY C900
> > >
> > >  properties:
> > >    compatible:
> > >      oneOf:
> > >        - enum:
> > > +          - csky,c900-aclint-sswi
> > >            - mips,p8700-aclint-sswi
> > >            - spacemit,k3-aclint-sswi
> > >        - items:
> > >
> > > --
> > > 2.43.0
> > >
> >
> > Hi Guo,
> >
> > Since T-HEAD C900 is marked as deprecated, is it better to also mark the
> > compatible thead,c900-aclint-sswi as deprecated.
> Yes, I would put below in the next version:
> 
> --- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> +++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> @@ -18,8 +18,9 @@ description:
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
> @@ -27,10 +28,15 @@ properties:
>        - enum:
>            - mips,p8700-aclint-sswi
>            - spacemit,k3-aclint-sswi
> +      - items:
> +          - enum:
> +              - sophgo,sg2044-aclint-sswi
> +          - const: csky,c900-aclint-sswi
>        - items:
>            - enum:
>                - sophgo,sg2044-aclint-sswi
>            - const: thead,c900-aclint-sswi
> +        deprecated: true
>        - items:
>            - enum:
>                - anlogic,dr1v90-aclint-sswi
> @@ -82,7 +88,7 @@ examples:
>    - |
>      //Example 1
>      interrupt-controller@94000000 {
> -      compatible = "sophgo,sg2044-aclint-sswi", "thead,c900-aclint-sswi";
> +      compatible = "sophgo,sg2044-aclint-sswi", "csky,c900-aclint-sswi";
>        reg = <0x94000000 0x00004000>;
>        #interrupt-cells = <0>;
>        interrupt-controller;
> 
> -- 
> Best Regards
>  Guo Ren

That's good for me. Just a reminder: please put the devicetree change
as a separated patch.

For these two separated patch in the next version:

Reviewed-by: Inochi Amaoto <inochiama@gmail.com>

Regards,
Inochi
