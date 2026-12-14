Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04ECE606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 01:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWCBx6X5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcv5n-00005x-7B; Sun, 13 Dec 2026 20:43:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xcv5h-00005Q-9J
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 20:43:02 -0500
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xcv5f-0005P2-De
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 20:43:00 -0500
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b44bdcea8aso1302385a91.1
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 17:42:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797212577; x=1797817377; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=GfD7iYXc51rADdbkdjaSn77pSjhNilTseB8OCZjHte8=;
 b=uWCBx6X5lKI/Gdr0mnOzgYjb77+f3kJqnhIzkwv4y5yfgYwAGqce0jGjz2p8L/x1Ac
 HhbDiPtXFIJy0gRQAmxAnlj1cx+wrB+v+3bLR95NLMA/nrnWNWwgH9Lkg8hALzEJEgpi
 Xfd2pJ8L91b27xBUE9u6fX1d5p25+ATrVrt7x3R4ok/7HyTJiEoIJ6eS1d5/Dtp2ZmJA
 nOrRuf6O+sC5PeLuuFgwqt2e7NchXHDbFsQZG749jrEux4DXm107/YZ1tzFvTGFyv8se
 ytZOvwF/XTzDIK0bXh+g59Yjj8JNNelcihzZc7S2+ibiO5Gj2DiOhS11T/cQkBsoVMjk
 OrtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797212577; x=1797817377;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GfD7iYXc51rADdbkdjaSn77pSjhNilTseB8OCZjHte8=;
 b=I4RLz5B3Ed88A/qIJ/jMlYXkdelFq5BhF8JucXmiGiKWnoEs7eU5eBxLV0nKwQGQHi
 1uAcejSw5s2HFJjg5zOp1i3a3XRh2Wuv08fLjzINpEkYthGADVf1xH7khJQQkqSmr8vt
 dkNbQuTF9pGD3EPFMh3Jj5vfsg2VR0yD3RA/z7Ddyg8kvaECRq5ILtiE0A0Q/w9waGHi
 KYEodtD2N1axc7i9P8Rj7HBX3uKsCONly+3S6IM65Ld5mPnwQ8AwsJ0gfFvnjkmyZYCQ
 NQ6Oof1MhD6pUDDrTIIaQ57OC8RT1+EEeUbYpbA+HfMHShgYhcJvVIdgd8K63vb0bkYZ
 SU3A==
X-Gm-Message-State: AB4q+uEXO/sXLrGqXvX7D8Mw0q8FydnOb4jHmXJVu9IWSLXLkC9ZBTGv
 i2XmwKoCtJYXzha5djELs8KeBU4EY2dvjUtS1DZ8NwALNMjO7I22FzqJ
X-Gm-Gg: AZFdTZfludk6+0wajpeOtPpOOBlaz2Kz+mJjm/up5er0A/+9IUSd4FIDNxpcSdc7dIj
 F9jbIm8BoHiaxqhlj/d3FMBF/32vm/ZuUthz5JKGmU+a2qzk0g4hjwdAk810zTACwc4uFsYBTah
 xSQFVEbIySIOTGeKYM2qrAp/oG+bQ80Va/06v2vc02vTGrZfV7HvUg3GcQ2iynD6lVGxo2q0L+y
 qxDvIiI/4ZonbIFqV9wNGNFnyuDWMlnHS7bWtkr0So9k/EnxN1KcMPDcY/dJNxksw78Vj9ql7Vt
 NCY8F+YTxzKurGsEtGCV5ItddewONhjVKwn/MylfhzbbjhuakQF/Ap6wbhHeeVXpqCxvjEqbxgg
 p3n11v9e0r1RYvoaiOmm7PQbQ+NvJJTu9GvcRNyNUYIshoiNuCqnOauNEHG8mZ2MFVN7l+5Xw2D
 i+Nzh+zp8Drd1LIN8tiCTtSycYvTMD0MLvUOKH60mg56Gdx9ySDnGe/HB7QanuO4X9bdafHUU8B
 ExWMaR5h4AJn3TctF7A0wNLbLGVW4Ti3KO2TgjT1nJpg8vlb7i6RXKzyeT7EXmxWHXbhPZvPo3K
 TJY5vfUA5wc5W4uRqauI/yk+BRoZpDdf9DzDTQ1ujq2+cIBFau5gqiig6w7ZXA==
X-Received: by 2002:a17:90b:498f:b0:3a7:9ec3:ea0e with SMTP id
 98e67ed59e1d1-3b8dd75813cmr3222415a91.22.1797212577563; 
 Sun, 13 Dec 2026 17:42:57 -0800 (PST)
Received: from [127.0.1.1] ([211.226.54.223]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b90fdae64csm1724119a91.10.2026.12.13.17.42.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 17:42:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 0/2] Implement some missing UFS Functionality
From: Jeuk Kim <jeuk20.kim@gmail.com>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org, Jeuk Kim <jeuk20.kim@samsung.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, 
 qemu-block@nongnu.org, mps@arvanta.net, tgamblin@baylibre.com, 
 j-young.choi@samsung.com
In-Reply-To: <20261211-ufs_fixes-v2-0-ca94b09a3f76@oss.tenstorrent.com>
References: <20261211-ufs_fixes-v2-0-ca94b09a3f76@oss.tenstorrent.com>
Date: Mon, 14 Dec 2026 10:42:51 +0900
Message-Id: <179721257133.4641.14980218348400331471.b4-review@b4>
X-Mailer: b4 0.17-dev
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=jeuk20.kim@gmail.com; helo=mail-pj1-x102a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 11:08:48 -0600, Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com> wrote:
> Implement some missing UFS Functionality
> 
> This series contains 2 patches to implement missing functionality in the
> UFS implementation.
> 
> Patch 1 adds a qdev property to allow configuring num_lanes reported to
> the guest. Linux fails to probe the UFS controller if this value doesn't
> match a corresponding value in the DT. Patch 2 adds a minimal
> implementation of M-PHY FSM states that are to do with entering
> hibernation. This is needed to surpress repeated error prints in Linux
> while the device is in use.
> 
> [...]

Reviewed-by: Jeuk Kim <jeuk20.kim@samsung.com>

-- 
Jeuk Kim <jeuk20.kim@samsung.com>

