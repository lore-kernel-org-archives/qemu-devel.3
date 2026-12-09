Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BC6606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KnVeWLmF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbOWi-0002lZ-Lc; Wed, 09 Dec 2026 15:44:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbOWe-0002lC-C1
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:44:32 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbOWc-00088O-PN
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:44:32 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b4fb5d96b3so3890037b3.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796849069; x=1797453869; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=W0AjlmZlOAvoNwwnFI7sK0aNi4iUzpWSruoVIiNlgJQ=;
 b=KnVeWLmFQ6Fl9/eXoOsCKMtOQwrEqAjsq8erjWoqDePyiezC9N6FjlfCPszqcZkAGS
 5lDinUyA/cOmcbdvuzRTiqUpyonQA1noXcgsLTGyumMR0iBGoiemnC4yHg6R1jOrYCwe
 MO56KR8AuJ2x7ylfFJBVpKi/NbW+aO4YmULkT9R0FWUsk2tnbZOS6h5cwqtTraoEZNT2
 ML9NtojyXpjEf6bYeGZhoTcXy1C71fsW3PWZwNc9KesWLK9zz4ln9snJZTCUhB4WHR9B
 z2CAfa9v4wQ8C8+l1IxU4NslWsk0RWjX0ywbK7nI0YU5ZQNelGKd7LhGaRWcETT4ny0G
 5B+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796849069; x=1797453869;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=W0AjlmZlOAvoNwwnFI7sK0aNi4iUzpWSruoVIiNlgJQ=;
 b=SsvRv2IcW3bf+40oZ1V/ZYUgDj9eMEtTB1rIif4rHJuylZjX5LfUG5ATX88/yWQX22
 9CS2MC7FniA25I6XO8Ng5xgoJaT4gKeqltrvmtMBzgfSF6qTmBkrNFk3Cv4IMNcXYpha
 e/Xm/ggvIhHX/VwUHE+XXhE4BRhvnlg26vwSaVMUaHED0mu7We3B1ca6+wZwrWgku70B
 i1Yj6H3AVhV2CJKO23bkVfKJ9gLiNCIf+76Rsbk1OE4Z7wDMqrGlFr/XujdN4gJcNsdb
 AsYycxx+3kOkDPC7Ln/ASn08IEb32Q0lwWCe3v78jQDzin9JbXe0fWQ3kCUrNm5apShT
 +kyA==
X-Gm-Message-State: APuU4Z/KG95lfarfoj7iojG3EG+NrbKfYiUwyeb+Q/ay7AVID+tK0i7D
 aVv9xfhJ5yJe0JzC76Pehsz17Cz4XZfYBfKHLU0k16zqnJS2ySZrSUH4
X-Gm-Gg: AZFdTZdB4lbVgmQ+tgp6qnHd3WVWc5QNddrrShOojUMv91iO5s47E8DzlhHtjOD5j4W
 FFT8xDFjzhOyMwIf36sT+SsdQvvXWh26ILeCKYT3tWEuXDcNcDBoqyU1yJd95BosRqLHfKrbxaX
 NsCnHqVrHsqTPr79Fc1xoE8bH4KORxREDCF3puTQJu2/Gqh5CpiBUpZ93JM4vwP4xQtt9RohyGD
 5TdYK5DpACRQ2VF/kq6Au4GSMztWdeFkEj8tWBH1xl/n8hYTU2yQ/3B5CA3g5+PRh7Q5M05loVl
 rQMXQBSMqslpz2WgfvNipBmXHhzOHvJ4/OPqR2RM2uHIpevCZccAp8cjXfQYaLbnmFWMVewFZoU
 T3n7lUQwQxKqJJjggRj7JHPIyvOrNQAZhKtTNLWr50cWekImRl8rVeMDLCt9WZQse/jRxJViqOU
 0Cy3MdDH1J7SQR/SR/TbM27Vvaz5kVLy60/Sfe7SmeMle5U/+xJbKELK9LvsvW2VY5umLW88vOL
 FVVAtXHTWNJKD4xdd8VKDiT1K4ZHKPxTMfcpIhpAVKQJaPHf1BYGO1Hy1UxAzOCkUGS7ZaDR4Ov
 +DT0TKtg62F9QUzvI2T/fkXYojc0IHL6ikG06naimK/p/mFqlTNmxPrsprF6LfSF5GFWDxW7bzM
 vtgZiklQFre9SVzjg5vLrQm0ggrNi7ddp6K7gGP/fLg==
X-Received: by 2002:a05:690c:93:b0:8b4:c9f5:523d with SMTP id
 00721157ae682-8b7485f2b16mr3909277b3.19.1796849068894; 
 Wed, 09 Dec 2026 12:44:28 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7366dec83sm14958057b3.36.2026.12.09.12.44.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:44:28 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/3] linux-user/hppa: lay out the stack and mmaps as the
 kernel does
Date: Wed, 09 Dec 2026 15:44:27 -0500
Message-Id: <20261209-hppa-user-stack-v1-0-63dc65238620@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBA0avIrBtIi6CuEi0mHWsISrQiCO+et
 PyL919IHIUTDOqFyLckOfYSulJgV9oXRnGlwdSm07qpcQ2B8CoK00l2w16bmbxtrXcMRYXIXp7
 /OE45f/+KU8BhAAAA
X-Change-ID: 20261130-hppa-user-stack-912bafc4cfde
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2428; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=pIcs/ontrSsUAHyWuiTv46b/tXUqk1LUqTVqFwU3zsc=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIl964WKPTYl2O6/9HakEm3RGY6V5asrJK5Uqn18VGw/
 HZJCz3Hjo8sDGJcDDPFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMYqHyOkxaGQWF5emFummFRQ55OWXJJZk5ucV6+UXpOYVpBfopWWmlWRk5BcVpwKN0MtLLTF
 1dXQzMjQwsXS0MHOycDQ1cXZ2MnRyc3R0dnUysjQ3MXC2dDRxtTRn4OIUgLlmhi3D/7z+6Y7frs
 /boCPE8y2i+LT17FiJdTH8+/6sDOy9z/jj2h6G/2652fMaY/7YfXj2VfjxLxu/TSyqxx8ZfMw5N
 vfE+wOvpLkA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x112f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I compare qemu-hppa runs against a c8000 (PA-8900, Linux 7.4-rc4) using
a plugin that models the machine's caches. The L1 caches are virtually
indexed, so the model can only match the machine if the guest's virtual
addresses do. Today they don't.

Patch 1 exports __vdso_gettimeofday, __vdso_clock_gettime and
__vdso_clock_gettime64 from the hppa vdso, as the kernel's has since
6.11.  glibc maps a page for function descriptors when it finds
__vdso_clock_gettime64, so with these exports a guest gets the same
mappings as on the machine.

Patch 2 makes the initial stack match the kernel's. QEMU padded the
strings, the platform string and the AT_RANDOM bytes differently from
the kernel, and left a 64-byte linkage area above sp that the kernel
does not.  hppa is the only target whose stack grows up, so no other
target is affected.

Patch 3 adds QEMU_MMAP_TOP=address (-mmap-top). An mmap without a hint
then takes the highest free range below the address, as the kernel
places them, and an upward-growing stack is mapped at the address.
With QEMU_MMAP_TOP=0xf9b00000, a static glibc program gets the stack,
vdso and malloc addresses it gets on the c8000 under setarch -R.

The option is generic, but only the stack placement is hppa-specific.
I'm happy to restrict it to hppa if that's preferred.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (3):
      linux-user/hppa: export the vdso's clock functions
      linux-user/hppa: lay out the initial stack as the kernel does
      linux-user: add QEMU_MMAP_TOP for a kernel-like top-down layout

 accel/tcg/user-exec.c          |  29 ++++++++++++++++++++++++
 docs/user/main.rst             |  11 +++++++++
 include/user/mmap.h            |   6 +++++
 include/user/page-protection.h |   8 +++++++
 linux-user/elfload.c           |  49 ++++++++++++++++++++++++++++++++---------
 linux-user/hppa/cpu_loop.c     |   4 ++--
 linux-user/hppa/vdso.S         |  20 +++++++++++++++++
 linux-user/hppa/vdso.ld        |  17 +++++++-------
 linux-user/hppa/vdso.so        | Bin 2224 -> 2592 bytes
 linux-user/main.c              |  20 +++++++++++++++++
 linux-user/mmap.c              |  11 +++++++++
 11 files changed, 154 insertions(+), 21 deletions(-)
---
base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
change-id: 20261130-hppa-user-stack-912bafc4cfde

Best regards,
--  
Matt Turner <mattst88@gmail.com>


