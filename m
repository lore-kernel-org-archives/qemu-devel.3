Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D73A606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=z2LvLsdk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZUqb-0003Qw-9O; Fri, 04 Dec 2026 10:05:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZUqa-0003QV-8Q
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:05:16 -0500
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZUqY-0005aI-Rd
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:05:16 -0500
Received: by mail-yw1-x1134.google.com with SMTP id
 00721157ae682-8b10d24345dso9121977b3.3
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 07:05:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796396713; cv=none;
 d=google.com; s=arc-20260327;
 b=Xx1u9sPO83pWRSVMpSL5aPuuYpkMTestXGbmM1SUcl3Z4oMFow3iGJBZ0wUcPz36Nj
 9Yi4Ftw23ICV0SGNVZ+XMJiFVrAEeKdPY+ImOj33nSW2N0k9W/iSVhOP9vSSKaKP0Wde
 SL9bnOxGN3vNI9ekBvUcdUZG3CkYmzQfP2ygKrPFXthzPd6AJzL+UBZjlqLRAKaj6DfT
 Q0Yque1UFRircTCTKXBuN93aWAa2lT2Kh3AMIjei4RAApzDO2ZF4vbLhUEoKnjkB2Wfl
 Bmhaqqg/KRwLg0h0l51d4ioEgq2XIn2kfeojYmEQmrFnFglAm259MBeV7Jbab740nhty
 11uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=HbFFoo6+6UF1UxWjAVKoOfJLZJjODtI1dGNsuPvxWOo=;
 fh=+hrPjvPyLDpsRHaEa+5zsFEuYBbcRUymEP2yCEfM6Rc=;
 b=dQLGB0QQxG0cBawlloxrV+o0oQmR3DvoMKaxOdpohiu2sHy79uG9865EJTLi1LQuyu
 Q7LI4c6XdtV9XRvcYz3kjY729Zx8syRUnpiM5tVr79jYmRLGLjL7NSzoKFNdkpeM9lNi
 CwC5KPg9rcLFEZksuZcpz0mQZcLUzJFsLqQCfe7ANexuRbKlpyqufw6qkiQ9fvjUZU45
 m1P/2qSHZs5705qwMkdYIZk1HtHjQyxbCoJIU7DMckSeyZk70Pfeszpp6Qp99ZZ/ZaGC
 elb/chM63v40pmiPJi6oKVcPF/bJqcSU24+Ypa21EBw5WpOpXxckKWf3Hd0nXbyFm3P0
 jRVw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796396713; x=1797001513; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HbFFoo6+6UF1UxWjAVKoOfJLZJjODtI1dGNsuPvxWOo=;
 b=z2LvLsdkVLEQRFQ9tltMLxZGI0Nq45m1tTRB4sGOy6vy0ycdenuXTt+ze6pkh3vU7Y
 zgg0kWECbAMpvYa6So+OwAcnAYKsgZApyyOyUk4/VMTEIMpEa+II1lgID2x4SibVrsuv
 mJ5+UX0YfLVtB2vAkMipFMotsM8q3JGyvNkbafjWJgxkFE90jktiBk/4R/WNoRg6B+x5
 caI5e4GUsqUnulOVWPApgO3Q2hhNL7v0u+7eZUp1do4Fc3ElyHkcjqaZn7zYZ94P6ATt
 LqawLlTnU3wuOfnV1BNLa4+Zm066TRJonjI8ThL7UAxEE+Xdy+UmiQGMmY7Ox2eTklIW
 qYpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796396713; x=1797001513;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=HbFFoo6+6UF1UxWjAVKoOfJLZJjODtI1dGNsuPvxWOo=;
 b=KO5jBzBeYr8SIHdn8CB1mDwLza3jjmxC0QZxpkJg7gsdQV1t1LsxqYcYtPF3K+/msQ
 oPYLRxqufM6xIuctjCDanHRAdK1uNGrACHm5VAFR2GIlIG16C/VJ0Y0embyxQ22WsLL9
 KST7MU5G+sTRQ2lXOzsh3Z8gJUYPD43b1wDdQ+z4q9W0eYef2GnK4KzpJL1/5dtqcPHq
 yEY8iDVpd8mkK/70VXbu1jD5ZBeFJ7i/GEmWZ9fM5fs8wwzwpP1WzMw6+1iqkHRlfX3/
 AgKxAGkmO3+aHBkRVjEv2tmWaIAkBiFD0l/0NaIqisswowVzXMoaezDGWdjqZ4R7PYS4
 DttQ==
X-Gm-Message-State: AB4q+uFXcyJ0VQlWkjOcNLzvFdVO7YzS+7GTibotEVoiV1puNhUkQPti
 +UdqKyKGvo88karI5FrdJCXntTSUvg+tERTCmn8mTwRB4Ad1W3Kr40WqwIglRDvm6UxDSTv2BsS
 bytHa/6Ld6Ad7CUpKUgf/6IFiBJ+Uv/UQRx5mqMkliCbZKndIfrpo
X-Gm-Gg: AZFdTZeJWdtHq/xb6Id/C0T9/7yfRW0TWYi/0Gt8/YrGRLxLaJrYNkCtn4e8kT92dha
 YkE5tOAB29H5jcLq7Q3GWbAQKio5cYTvWGp/2QbUDYPTia40iV5R8FRp+SejVKwvjXIcUbdxIAP
 ruBEbGwGAa+XXoSxKKQuspcLS8aCNEwGY9+RNGTscSMHRcFyQgjubSgcOJupwJgAORXZAsDwbK4
 ClPemVDNMSo0AOP3n/ACpW24gw3RC8Fen9L2Fk7Tloq+BMQv8dl72oWOVb8bOt3s0jSux+cvMyU
 kaIIQNHmVLUtuQkwDjmIDbpGIXMyUUGSeDxM/2ZNaPZ8I+BipmjW0gg1mUhgmNXlI2QND5NYRxh
 LRMDTTcA384IpSLqVywIvED3Fnd0quvjn76DEJNwBCR/PEdb9/ZrZ2iefu6a3EBAtKOgJXx/5YH
 EhM3xQvtqYqUffGUZaHEBw
X-Received: by 2002:a05:690c:29b:b0:8b5:61d:f3ff with SMTP id
 00721157ae682-8b660d8ba18mr13465277b3.46.1796396713202; Fri, 04 Dec 2026
 07:05:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-3-peter.maydell@linaro.org>
 <41a54b6c-495d-4778-8490-751809f19bf4@redhat.com>
In-Reply-To: <41a54b6c-495d-4778-8490-751809f19bf4@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 15:05:01 +0000
X-Gm-Features: Aa3M54r79dgv20RKJF9dM2SGi26K_Bw21AIVN9urhvUTIkj8-HrmA79PvIMhkeM
Message-ID: <CAFEAcA-xLe0Wd+ub94Y5LhiytTSvY1yvwKFpWJ9D=i7OfNoEpA@mail.gmail.com>
Subject: Re: [PATCH 2/6] util/qemu-timer: Add optional reentrancy guard to the
 timer API
To: Thomas Huth <thuth@redhat.com>
Cc: qemu-devel@nongnu.org, Jason Wang <jasowangio@gmail.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1134;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1134.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 15:00, Thomas Huth <thuth@redhat.com> wrote:
>
> Am 04.12.26 um 14:19 schrieb Peter Maydell:
> >
> > +static void timer_run_callback(QEMUTimerCB *cb, void *opaque,
> > +                               MemReentrancyGuard *reentrancy_guard)
>
> Would it make sense to pass one single "QEMUTimer *" as parameter to this
> function instead of the three parameters? I think all callers should have
> the "QEMUTimer *", so IMHO this would be nicer.

We can't do that, for the same reason that timerlist_run_timers()
has to copy various fields out of the QEMUTimer* ts that it has
into local variables rather than using them in-place -- this
function runs with the timer list mutex unlocked, and both other
code and the callback itself can modify the timer list and
potentially delete the timer.

thanks
-- PMM

