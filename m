Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002011;
	b=Cs+uaeWbAu37+mcuGxJKAXx9Vb5X0B6hOKdqwu2Vk7bGR7aG5l51l3l0wIq6X/PadHG5
	 ryoKHg8xkJar+ucDU+HyiMRTKLxNEiu3IVg6mXkDFfWebHTrNajhtNQGAb6Ng7zS26iO2
	 rOqVhRB1GYBkUhiNAiSimXEDfqsIg0aaztV/J1ePKyoHzt/V/oU7U09OdaR/rUPynt+uc
	 sFRzdzzpMsZ0CsmZWfDSTOsCtQdD0fNBdAZnnGYuNRd45Qiwmo6oEOYEWFoGwUctlS0qL
	 jvB5rmQBTYAcqg3fs4Wsb9RIOow4ts23p/1G1W406FzpILnIlEiIdH5wA3xGgiGVFNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002011;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nu0JjaMUNddHT8QpzlNxBu7dAinaiWuk8AB2sKp6zLA=;
	b=OfYONZOiVpBd4FiOXPF+Z0GLorTwSDhPURLNlAjOPV/dRCG7YFpL3Wv5pfg9giHAqhMa
	 HdMycB3tpPS8YIyYxu+7UYxXLhSA4lCtzNlbWSt5luD/0BKLIha7Plz5A+Ida+GI44AEJ
	 KQKU0/3AXu+Q9FuFK0GXe/ElciNXyAAPcfd5itbDt8siKl4z87F8v0DC1zCIP2fri169x
	 2eJLbN34L5SbT3HvUkebn5YLRmmxQLfbiE9oIQfDmYMWePo1R3DPk6odkaIP/3uXzGiXT
	 xj8mhxIkS/0T6jcb2yIzJkq6xyyemMcEnjgfR2FDJNn3Kkwqp+RPU7Ekz9Nol8ESyYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPjGyXRM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB35606A327
	for <linux-csky@vger.kernel.org>; Mon, 30 Nov 2026 01:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPjGyXRM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F03E1F0089C
	for <linux-csky@vger.kernel.org>; Mon, 30 Nov 2026 01:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796002011;
	bh=nu0JjaMUNddHT8QpzlNxBu7dAinaiWuk8AB2sKp6zLA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hPjGyXRMtmuXcDFzUqoUi2qnNEaeg5sHmK6xh5jNullob2LyxIqsDU8Mf5Lp1Lz5T
	 BBGTroGBfsOiaH+omYiCkAW56GXQULZ6z6tT4TR/8YvwZyjR4mdCcDyGmc14mfEkVH
	 jdxpGs43UtWwnZDkM2+m+kFAIP8c0Obm7Xy4rGOYJZbfc1M1QH8jiXhqGVTDwnJ2t5
	 /qX5Af8LnKrpFw26WeW3jBJBLT5/TLQQC0K9iYzLRBY7GpjVfEQ1pucNeea0C7B5Y1
	 lhGYZd5QonU9pFAAwqHWAnWkY+eqshR3LXG/5fyjRDF+RqiQ6mJ6YNoqioPc4WxJys
	 8O+7M66eyTiaA==
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so6120846f8f.0
        for <linux-csky@vger.kernel.org>; Sun, 29 Nov 2026 17:26:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFmlq9keo5O167adAcop2TzEUkkZZt7aMLAVHJSJmyxD8cBxd6lJhRc7L1ntWFDYN8jo3DtlDlFeAGD@vger.kernel.org
X-Gm-Message-State: APuU4Z8sx124u4cn3wci6vyJDBUNDwt5hRy6IDoxQ9uK4SxAsKomJQcC
	ZVBUJodu1ACI30z65u4sEyP6Z+tT9v5as6SG2WPTIpUM9XKLeC/xOnNS4/3M97XHrjvm9MZnj2i
	Oa1EQJZIH5WQuOJ0oru4Dh/aKHo4KbKM=
X-Received: by 2002:a05:6000:1acc:b0:4a7:a8f:5297 with SMTP id
 ffacd0b85a97d-4aa57b91bbcmr69171071f8f.19.1796002009747; Sun, 29 Nov 2026
 17:26:49 -0800 (PST)
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org> <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
 <awujpqBwzap2_nF4@inochi.infowork>
In-Reply-To: <awujpqBwzap2_nF4@inochi.infowork>
From: Guo Ren <guoren@kernel.org>
Date: Mon, 30 Nov 2026 09:26:37 +0800
X-Gmail-Original-Message-ID: <CAJF2gTQLnAkxB5nGn+69ZqqphCVgnRdofa99agonKWdkVs6nRw@mail.gmail.com>
X-Gm-Features: Aa3M54pw_DpPju80yBKh4i6c_Psld7S8kWqatkhCE7ZVNIpvlTUQeD_fRX1UT-g
Message-ID: <CAJF2gTQLnAkxB5nGn+69ZqqphCVgnRdofa99agonKWdkVs6nRw@mail.gmail.com>
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
To: Inochi Amaoto <inochiama@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Samuel Holland <samuel.holland@sifive.com>, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, Chen Wang <chen.wang@linux.dev>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-csky@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 12:03=E2=80=AFPM Inochi Amaoto <inochiama@gmail.com=
> wrote:
>
> On Sun, Nov 29, 2026 at 03:25:21AM +0000, GUO Ren (XuanTie) wrote:
> > Add the "csky,c900-aclint-sswi" compatible for the XuanTie C9XX SSWI
> > device. The "thead,c900-aclint-sswi" compatible is deprecated.
> >
> > Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
> > ---
> >  .../bindings/interrupt-controller/thead,c900-aclint-sswi.yaml         =
| 4 +++-
> >  1 file changed, 3 insertions(+), 1 deletion(-)
> >
> > diff --git a/Documentation/devicetree/bindings/interrupt-controller/the=
ad,c900-aclint-sswi.yaml b/Documentation/devicetree/bindings/interrupt-cont=
roller/thead,c900-aclint-sswi.yaml
> > index 0b34ed5b4639..edaf3af49912 100644
> > --- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900=
-aclint-sswi.yaml
> > +++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900=
-aclint-sswi.yaml
> > @@ -18,13 +18,15 @@ description:
> >
> >    Following variants of the SSWI ACLINT supported, using dedicated
> >    compatible string
> > -  - THEAD C900
> > +  - THEAD C900 (deprecated)
> >    - MIPS P8700
> > +  - C-SKY C900
> >
> >  properties:
> >    compatible:
> >      oneOf:
> >        - enum:
> > +          - csky,c900-aclint-sswi
> >            - mips,p8700-aclint-sswi
> >            - spacemit,k3-aclint-sswi
> >        - items:
> >
> > --
> > 2.43.0
> >
>
> Hi Guo,
>
> Since T-HEAD C900 is marked as deprecated, is it better to also mark the
> compatible thead,c900-aclint-sswi as deprecated.
Yes, I would put below in the next version:

--- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-acl=
int-sswi.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-acl=
int-sswi.yaml
@@ -18,8 +18,9 @@ description:

   Following variants of the SSWI ACLINT supported, using dedicated
   compatible string
-  - THEAD C900
+  - THEAD C900 (deprecated)
   - MIPS P8700
+  - C-SKY C900

 properties:
   compatible:
@@ -27,10 +28,15 @@ properties:
       - enum:
           - mips,p8700-aclint-sswi
           - spacemit,k3-aclint-sswi
+      - items:
+          - enum:
+              - sophgo,sg2044-aclint-sswi
+          - const: csky,c900-aclint-sswi
       - items:
           - enum:
               - sophgo,sg2044-aclint-sswi
           - const: thead,c900-aclint-sswi
+        deprecated: true
       - items:
           - enum:
               - anlogic,dr1v90-aclint-sswi
@@ -82,7 +88,7 @@ examples:
   - |
     //Example 1
     interrupt-controller@94000000 {
-      compatible =3D "sophgo,sg2044-aclint-sswi", "thead,c900-aclint-sswi"=
;
+      compatible =3D "sophgo,sg2044-aclint-sswi", "csky,c900-aclint-sswi";
       reg =3D <0x94000000 0x00004000>;
       #interrupt-cells =3D <0>;
       interrupt-controller;

--=20
Best Regards
 Guo Ren
