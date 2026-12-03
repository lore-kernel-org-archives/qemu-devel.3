Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5BA606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=spacecubics-com.20260707.gappssmtp.com header.i=@spacecubics-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HW16xhGn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYvq7-0001im-FP; Wed, 02 Dec 2026 20:42:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxz@spacecubics.com>)
 id 1xYvq4-0001i4-IE
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 20:42:24 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <maxz@spacecubics.com>)
 id 1xYvq0-0004np-RA
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 20:42:22 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38644aedba1so23200529eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 17:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=spacecubics-com.20260707.gappssmtp.com; s=20260707; t=1796262139;
 x=1796866939; darn=nongnu.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bV/0kWhIA7kEmHs2z/95Hce3xDlc9e84KrVMVaEGLzo=;
 b=HW16xhGndlQdgiaGX/NrrgCYYMkdC5ibX3o7tQNmNs6Nlw22uPbb3jvpefOWFsgKts
 8XPlUEw6wXsDx7AC1qXtODDKw0t16KZeisUz1ul0EVIlML57+KlIWOlnmfmDIVHK5O1j
 +yCrirgnXr7qZu+sXxsguTZXOIw/eG2k7nOyl5r4P0TY/GzJ2iAjf/Osco57dvrvGJil
 ZQa64PhN8wKJQoAk1/CzxgUh7wN5MtvlqdIgzbquSbiT/N7G8RTnOcw1DVbbyrhiQ8Db
 07TewxPeMICiTMtwQlYYTyHGpj6SH9mmmj5YtwrK+m4slwpkA9N4w3fWhAI+DTxu+2VD
 NJ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796262139; x=1796866939;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bV/0kWhIA7kEmHs2z/95Hce3xDlc9e84KrVMVaEGLzo=;
 b=A36lYvz8Vre9zWRmkedTOMwEevYZ0D4YatIk36U/MelzSN6sVlVSx9kHc6VKfDD5jO
 NfbgPhf+ZR6VTOUdzvn5G1+FpGpXO3NtljVvxnMJrsxG7pcSlzaWaQ1sPC0g2Y4kKKBA
 vZPWaMzEVhWQds2BeS5y07lNUL13uUIJTGUUk95lrK3FZaL77k/RsRyncMub86Wu6GNF
 TS3sfzzkTxRIvZ/CuaeH9hU2C3+Xictgy50QVtvRK7kRXjPFLho5Oz0MoJ/LBU0wonKU
 nfa9vdXOjvwAmB9oXxKSXXQsn4NeYkSwtCOll9BbCp3xsxZrKySdYL91BlktofujAFmD
 9fGA==
X-Gm-Message-State: APuU4Z90ht5SGL6uIDDMUpRkNDJf/0zfRbxfMO38xwcqt9lPaWi5UxR8
 8kTyZ3LqG44w+qJYo9lg8bsNE08BNI0LmBhz/7yqJQVNINeD8wSkUTwZf4CQ5rq/Y5g=
X-Gm-Gg: AZFdTZeZqL0CoXbM/XFhySC29YUF83mz0Sw8+N2xYU+w+KFN+sSpT2O06ndp7FQy2Cd
 Lv/elW74RXdacbKBIB1iuf1b8wStg+VaR0LL9VdmlXjx5aIMdv0M9j7AFAjFJCU9EG4nxJu1MoT
 z4gnymE0sJBg3r2Wx/VBRJfHUHFUAP5CdQiU7k20hmW2nuLq0tJHujCAun6hK2abEpR2p+WXazk
 H6SNMcHUNXdpASD3toDkfze/YazNuXirVkweJP1ASx8yezmAHhmJpIyM+F0xxL84/v4AkFqYoRc
 kcXsaU9Ph2zDxnc5SoU4j5haPHl86p0XTcpyZ+lqnRFy2L8fAdmf2+za5XIwNj5qIYv59ArKnQK
 V0pa58mItmunAL5l40AEJJneyDdr/gh13hY/xSE/uKgzo0Jf7NwO97O43zTrVIyK83rCzFEuBak
 eyeVEl4YGcpw2BNhc4oDGQ4wMK8ldErFcu99L+EsUgvEVxLdvvZoQQ1KXWNxCPXW1yuxNODhLGM
 595FFzKx7N5aK9XC9SUMLbf5t4YQ0+Y/x6oVHUccHrrR8BKjTP6dIjCQ/36a7sKQYSakF9bp0EZ
 mnmzRefVNKSaG3lekXIiS8hlZvjqQev9dHFRBUv1BogQNXuQZZ6HjdrZa++r51xNxD4SBX4jAlZ
 3SiNK0/8=
X-Received: by 2002:a05:7301:6405:b0:36e:aa5c:7851 with SMTP id
 5a478bee46e88-38570355b25mr43956680eec.27.1796262138778; 
 Wed, 02 Dec 2026 17:42:18 -0800 (PST)
Received: from spacecubics.com (58-189-220-39f1.hyg1.eonet.ne.jp.
 [58.189.220.39]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38707b612cbsm67881082eec.4.2026.12.02.17.42.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 17:42:18 -0800 (PST)
Date: Thu, 3 Dec 2026 10:42:12 +0900
From: Maximilian Zimmermann <maxz@spacecubics.com>
To: Alex =?utf-8?Q?Benn=C3=A9e?= <alex.bennee@linaro.org>
Cc: qemu-devel@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Subject: Re: [PATCH 3/3] tests/functional/arm: Add SC-OBC Module A1 test
Message-ID: <axDIIrgqCAmHyLx3@spacecubics.com>
References: <20261127-add-scobc-a1-board-v1-0-b572280dcde1@spacecubics.com>
 <20261127-add-scobc-a1-board-v1-3-b572280dcde1@spacecubics.com>
 <87a4mutckx.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87a4mutckx.fsf@draig.linaro.org>
Received-SPF: none client-ip=2607:f8b0:4864:20::132c;
 envelope-from=maxz@spacecubics.com; helo=mail-dy1-x132c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> It would be useful to include a manifest/config in the directory and the
> reference hash of the zephyr checkout in case people want to
> re-create/expand the binary.
> 
> But otherwise thanks for providing an image for the board model :-)
> 
> Reviewed-by: Alex Bennée <alex.bennee@linaro.org>

Also added a small README + manifest and config.

