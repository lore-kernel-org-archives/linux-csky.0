Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219062;
	b=ADivDkLn5PoHfqaHcpiEzgalz0/t98qhBqzDC4LlECSUAjFdvrP8j3oSPycKJpvKq/Ir
	 nHYBY9pVZThu88YtjF060sRyOwtjLxWQ46/wnIAjijSdSIM/RbQQEGQ57FLMeLHn7JH5z
	 aQLSEvvd44zWH5lmKDHR+7qV9dVtK3wGwb+UgTk1A8Ey3OyR1w5kzEU+jtald0lpX9Chd
	 1ViMmyaaTYC3zUCzEXL1TAxkv+c7Kvu4Nejv1AxtFGlhUPIuXW/ADp5EtLA+EZROloN+a
	 TKuquoMs2qoxvQnbsaDO4EISdiM9PEjytJVJKzULn4uN5irwdlAww4ZDXU1qBcBJoEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
	b=kTKRytSh/6rcMnpyhTypYbug/Oysw+8vwWn9MkOYUW0V7aYYxGYYUN/LY5azZhAkOQwI
	 dtsdtNlT/enakokwKsOOsAAix/PEe/pFAbUjYs9dVLac7HpLbo+SlBW7Xz3fQzTId3iJl
	 opDKaAQzJhBrrB5jaTJtSqWA3efLT5XU0BuxjtVUkH8HYmxYsUT9aR4xZN4wVbEL3+RBN
	 SkUL3VGDQeK6ly8LUnjuyFwCy5R7Pt3WLWtq8nm+/RUzWO3j5BZuEjx9z/aBdNtrf/Rlx
	 7m9b2r6E/9FejTafpGt5x6dBwg/K4+eJPqHd/SO6R8ytcYT4NN4dQTGURCzX06fM9Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=seC+HROm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AC7606A331
	for <linux-csky@vger.kernel.org>; Wed,  2 Dec 2026 13:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3AC7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=seC+HROm
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9496473b511so1541269085a.0
        for <linux-csky@vger.kernel.org>; Wed, 02 Dec 2026 05:44:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219060; cv=none;
        d=google.com; s=arc-20260327;
        b=EtdNtfz+x7CaA66U6B6yyvVcP7nly1H2Kz+9Jx+0BBDuAIKLyZNiaVYkt0KcnRt+zz
         9avgxTF2xFw4KVJQYG9qbCtDA9P+EXVuUe+wxczJ4MU0dDUpthdwF1meNbma+ENvyM08
         Z2yYvKCbTAqc/kxPQlKmYmK5MWt7n+KPOMK6ljvCprZkGLc4PITaBVoLnVB/ka2kgBAd
         MrZNXwZAeYBMZbx5Lu82Fk6Y4sIJVVEMyIdk2Ussl3swoSLtCar24VqCTITsPRa0/twa
         yq0ABftCjonuWZdoadI6WZOnFlIyOekgMYQmzmvttUiDZj3Tt5uvFZ3ZY2MIBWTk0E9l
         Ou/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        fh=Rb5DZ9S4kAo8iGke287A4ZfEFpWTnKEYSb8v3/Eg+vg=;
        b=OBAsKgqUnvIVLxhVtoUl1wbNKM8LzYeOYyX8lDYrI7uwOHqsE8bxFjyl8e3g/mruZN
         Lz3HVWNfmab0MmuS5wXQFWWF2oAj4+YD86QK6scqNsSzVyD4zVNp5WGUxF00lMDMU9Lm
         8arI0QAr5gWy4xoXjeFnnNV+IG4b7li1KVbg0g6zZN8nkbMA1VZ/5yoImPU6x9U7+rWE
         F9O4JlDMstHCnI/QcxaLM5t+a8EHuOQzLTACaqvT7pritJZJp0UQiXJ0VMISnewSvefO
         WI0E9C997+MNyuhv546n6x3f/OJ7QWT7rrHN4/7hnzcZ33xoZWb6yflVC4CDggB/BISR
         US7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796219060; x=1796823860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=seC+HROm0IX7hzVZlPRwzR3Q3b2K2TCU4/BYKt2uvEUxo6qSziV2PFn8WHUsAWyO66
         mRM1CNy382mAtKivDGMaIKsYUeg/8h2tmD2E1TYccIEwyEnqwXrbo7ILce/JUyh7ZqSQ
         30lURA6xJyhHtpRk5Ze8YausoQyP70uIxA4ng1mRxNHe8HVdFmFLqN1TC8SGKaopH1Av
         h5B/HZSIxA4s8yTIK9rQam3UfBUTjezEOJEunE+b5rUs5uxNovo6INp6J6J1S4Pwj5XY
         ZJrU4Ph5JHRaiB5usxQCsNIgN2HW9Ulw72cuItSc7Uz4dlWNd5My9hMQKx2GkbTGEnUJ
         0EKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219060; x=1796823860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
        b=pO2VNADepNF+YYgVmh42fxJNmHTqMHx08zuBAuQM8cvQnBA8r+Atfg9Eikn1t2BySY
         kCkQLG+KwZow8BN64OXRymFLrce9RfwLsOLNIgxblCFbPE00UYuX4G/xUIzQ9U1SnO2y
         JINbr1M96cH8sJuuHpfq0DfulL3UwGQ8PIAml4TR482Avz7/JMZRDjeS7+hyCU8qhQnr
         3LZgPUBWOgCiT54eh0W+nXpaR61QaGXEvitDeJY1AqNi+KdGLIbXkxZEQ+CguAqA7nEo
         l0m1z7ysm5Lnjot2L75rEVa30wtFa7nNE5Glp09V81RBs6sG+EejHudC01kjs2UXK2Xv
         hPDA==
X-Forwarded-Encrypted: i=1; AL+hErGM9oGLQ8sdmfKUZkp0vZX5XJ6ZExKJUIFUWkyFUoXGJfczfqZ+SGjNgyu92mEgjSiNfkQBpLE43tN0@vger.kernel.org
X-Gm-Message-State: APuU4Z/B0DgLBNfzjfxKij9ZaqYq1R76hnxlAgqtlAyPztyAWRaiSqzB
	1VLzu9+U6hfvnufL4iS6D/5AZICXVpkJOy0W+IeWyYB5FaQzDRTlLu2mntGPojZIKIg2v0E/Hcy
	WfaAEkKh2jGBSd35ycE5wkrAx184f5WHwhIw8ZRPJJw==
X-Gm-Gg: AZFdTZe3HjJlJsPBRA8TBFV61L3jCYG7N6r//PlMFGLkl5LUXC9Kxs8j1f+JTsVXelM
	4/0yMVJfZrbtexQ22dsCnyKRGZDV4ab1nrycJMxOAdu3AE5oPCwNZA2GPl+7KZC3rOjD0WtJDb3
	OYAn6RYqN4GVu+zPE3o5MjtxbBsgaeo5pEO2Q0q0tUHNNLOtHXThvAjN6FsDSOuHg0ENcfPmJUW
	G5lsXOgXx3v7FfoJb+i7rrPaTIHPdNUHslbwai/fPA04mneF5T9C+eAePQ68T2gtMDZ/7IRe/dw
	jG1I952OgXGqkT5469Yshz8/gfljBFq2SuOp3M8Ot+iRzmXW6pkfUw6xHdOP1r6+BlcAXfXdJJj
	IBdej597oAqlfMZSavFWy2vmXAGofPzrcnI72qdt3DfzdV+qRv1hapwGedYU6srH4LG2rZg==
X-Received: by 2002:a05:620a:1a09:b0:93f:22af:ccdc with SMTP id
 af79cd13be357-949b340223bmr7157805485a.4.1796219060398; Wed, 02 Dec 2026
 05:44:20 -0800 (PST)
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202032044.1705331-1-ericcurtin17@gmail.com> <aw_jWZ_swp33wzh7@gremlin>
In-Reply-To: <aw_jWZ_swp33wzh7@gremlin>
From: Eric Curtin <eric.curtin@docker.com>
Date: Wed, 2 Dec 2026 13:44:09 +0000
X-Gm-Features: Aa3M54oSStCtf0fr_ZCIJRFm-L9c-4-7fpSwYr_5KTl-ubkqjftmQXy5q7qEtfU
Message-ID: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Muchun Song <muchun.song@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>, 
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Richard Cochran <richardcochran@gmail.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Russell King <linux@armlinux.org.uk>, Samuel Holland <samuel.holland@sifive.com>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Gary Yang <gary.yang@cixtech.com>, Fugang Duan <fugang.duan@cixtech.com>, 
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, bpf@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
	llvm@lists.linux.dev, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 9:36=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> Obviously NAK to this, and everything you're doing. Stop.
>
> On Wed, Dec 02, 2026 at 03:17:36AM +0000, Eric Curtin wrote:
> > From: Eric Curtin <eric.curtin@docker.com>
> > The patches here convert RDMA drivers. They apply on top of the core se=
ries
> > [1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independen=
t
>
> The 'core series' is you taking somebody's previously submitted work, fee=
ding it
> into an LLM and putting your name on it.

Could we avoid telling fibs please? The previous work is attributed
for, one of the
places is literally one line under where you left this comment? The
previous work, is
also 2 years old. At some point it should be ok for someone to pick up
and continue
working on a feature. We can safely assume I think, the intent for the
original work
was to iterate on it and get it into a mergeable state.

I'm hoping to first iterate on the original patchset from yesterday,
pausing this one.

>
> > of each other. Patches authored by Ryan Roberts come from his v1 [2],
> > updated for v7.4-rc5. The full tree is at:
> >   https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2
> >
> > Testing: allmodconfig with the option enabled builds cleanly on arm64
> > with all of these applied, and the defconfig kernel boots to userspace
> > with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
> > this series is not otherwise exercised on hardware.
> >
> > Tool use: these conversions were prepared with an LLM coding assistant
> > (opencode with Claude Sonnet), driven by build errors and followed by a=
n
>
> Sonnet... *shakes head*.
>
> > automated review pass. I have not hand-audited every patch, so please
> > review with that in mind and tell me where you would prefer a different
> > approach for your subsystem.
>
> "Please donate your actual human time to stuff I got an LLM to do and do =
not
> understand."
>
> >
> >  .clang-format                                 |    807 +
>
> <... 12 MiB of text ...>
>
> Sigh.
>
> Please stop with this, you clearly haven't a clue what you're doing and w=
e're
> not interested in your faulty AI slop, thanks.
>
> --
> Cheers, Lorenzo
