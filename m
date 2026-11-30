Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B8A606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NkTOwrLY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1hP-0002t7-E3; Mon, 30 Nov 2026 08:45:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY1hI-0002pd-5y
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:45:36 -0500
Received: from mail-yw1-x1133.google.com ([2607:f8b0:4864:20::1133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY1hG-0007lD-L2
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:45:35 -0500
Received: by mail-yw1-x1133.google.com with SMTP id
 00721157ae682-8b4ea3c5afaso70218397b3.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:45:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796046333; cv=none;
 d=google.com; s=arc-20260327;
 b=i3IowjtuOayrnWdbhFDVm/g90E4JQWubkX4/sqCbvvApNnOlX1ypap35AQtyxrw0Qd
 tIA6q9z619CRful0i34sPNlpyPp960/I3gQXg9bgRuMxK/Sb9qD8WTQHS2Ds/s1AUQGx
 LflzSXd4DfWlQW2r+F7hKazN/srcIw19UwCtpE+mV1uJBzCJ+O30+B3CUpqb9wFSKpBZ
 IGneIYZT8HfkD3ltG+zWNld/HoRbjiU3xkkO2tv+UWLD27F1MuHpt+zLXnfgckKjOFy5
 qSGoSWu1csWlS76I8fgF0ydVYJROtCIpF96v/EoLGWn5kEYv07Q0bEG0tXNo8GTc9aE+
 MAww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=bIGUX8mnfs6RvK1HsfJY0yXuFYdcjkuOCdP4TMhlR8M=;
 fh=dnHeUpo98PG6oOwshEbsWlqCk+3Wl43+5DlHxJAXytQ=;
 b=CEHmYB/C+ptZFHzU5s85/k8uYCLnsE5Xl1QN0lRDR2jPdnpkzoPQVfQFaKLFrRLUCI
 fbWOGapAgedb0PIEWlfHy71JMHRPRoGIcsE1riNPrTpkAAJJEZ2yS94fkSbGE6v3OEH9
 KVe6pHqd5WpIB5NFmly9Z1r8zrcqC0IxF4pUJ5Mxh8F/e1sCU78PtIRdmaCS/f0PM/ox
 Cy7JBB/PV2fr75j40jUlJq5p0UZ8SjurxT5+vhGCXUIHLo0jrVv8HISRptNUXBf0KuIq
 MqBSSB1bwLdbgLQ7HhIHhh6DukgzUgLbTF8ZG5xp4hOnDjZmRisThK//qwoqWLrhe0yT
 TF+g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796046333; x=1796651133; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bIGUX8mnfs6RvK1HsfJY0yXuFYdcjkuOCdP4TMhlR8M=;
 b=NkTOwrLYjP5quc+xaS/r4sP2SQEe5451r5+TPZDoBu46PwgValgUQw05a7orokpntR
 nFCOCrp7eS8C1oivNpLZhqXQYj/TlA52ASBBnnVpTmNfL5jbotWAXweRxVxRTn03RsPU
 G9cxayIsCfBSU/2AEDGn32GGfn/kZzXWA/EC7CIfkmiRLC4BNGWnSZyXnciY82X0xd/o
 0wglNXxuGZTa2KkiFbSCLyzHit6qUEtzlYoL++7Srw5/9ulSC7cHzI1G6MalwVCjLnQ3
 QtaMLCHD3stQLe+RVhTkGcw/SyMS3QZjAbG/NWAZOYjFNWptYffXcIknlQh1nhr9Jj4e
 WNjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796046333; x=1796651133;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bIGUX8mnfs6RvK1HsfJY0yXuFYdcjkuOCdP4TMhlR8M=;
 b=vyz4JnfNVPDLTR7XdEwtcmZunreHM48gfugnDDSgacBhm6ZX33zVX/9jvlnYKpH+6y
 BSR6JRuMn+tDvbAdWZk1PkaJHJ9oOvfzxe3CNXl+gL2a7u7Xn/q+dN7euuNIUl6VGFkg
 xLuMcHaZLasfZbLO+wCqk3/Rd9uieTdi9zeUQBt8qA0OjgUkmhFwmAa7qakEaROBORij
 lICfULsuYizdhmwl44ctqeE+8bIl/hH6Q8U3FaLoGbrgtBahirs9ZXuWnkqXyAGwMp4d
 zlb0MAzg9pBuPBllgKqwXvJ8sj+UR9mSd0v17dL9lLuhyDvwzOZN+AHEoD922xX+6m1W
 ooUw==
X-Forwarded-Encrypted: i=1;
 AL+hErFZfnJ/m5f0yNduaUQiB/sjLUP/9Bs1OT10o/uRZhBtLvwpVXEFPwaO28Dv2wlMYMwnTjlU2rSnKU5S@nongnu.org
X-Gm-Message-State: APuU4Z/1LNQZ2hRS3hagbmshi+JdEMmTvarEPhv0f2VUB3G0NGZpYyd+
 JHDCTcuwp4r4v2gNqP4rFykYPGiz9rBP32psxEwNsw11/KyHU7YpbY9SjRmfBTKSZBunSzVCTeP
 /h04pnyoMddQocVp07haUk2xiCFflSfZz5T+kn13moA==
X-Gm-Gg: AZFdTZdAE3+fUxyAM8NqwAGSu738vRB7GRu/C4f1OxTDZuH/aW9VKwYg+c56ActY2HR
 uFgrNOKI6SkgaiOGuW17oIrAm8YLaEk9E5Zj1ObWslRK0GCwhJcKIJqhwx3DauMMCQ72oYD0IV/
 nfTdS/mT2v6UC6yLSBOgi2C1VD/xaHGnFg6OBNnzu0Cmy54D6Ig44CzK9LTVuhdw/bOTpAfbZdT
 ESdBHLtUSsKjyFGGC5f81uJ935PxAKSNW3tTY/74iTdJdF1PhlgFMLzJuQsOZbI21AA45+VGJAP
 QZXmDcgCuxcNJqXwBrHuL7iCcSqiRnUbE/FEtIr6G60pXkn9QFyImXWl1Qg5J1nSACQMPa3rikr
 wy9T2Q1wBzTaKfZ4z0GbxtBZjM9EYZnNFBIVghz2l6PJ8N8sfOXzJJAvZCF8u2/YKHZqmz+goSW
 Ba1VltN9EZTXO8kQxGVHSc
X-Received: by 2002:a05:690e:408e:b0:67e:9fbc:5345 with SMTP id
 956f58d0204a3-67e9fbd2fd3mr190454d50.95.1796046332956; Mon, 30 Nov 2026
 05:45:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-fix-virtio-console-port-name-v1-1-9a48f86aebc6@linaro.org>
 <DN8KZQZL4RB1.21IXQFUG3RC98@redhat.com>
 <CAAjaMXab+8HEAsVA2TuNrUs72EaPykQJxCW7TC3j750Ohh-j3w@mail.gmail.com>
In-Reply-To: <CAAjaMXab+8HEAsVA2TuNrUs72EaPykQJxCW7TC3j750Ohh-j3w@mail.gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 30 Nov 2026 13:45:19 +0000
X-Gm-Features: Aa3M54qVsQaIhEwGsGw7721wZmNOdsSqtglaNPYSfiEYLqosnVBZ0eY6wfTe6IU
Message-ID: <CAFEAcA-04FT6n=zTxz4fK63aOZeXWjHhw-C8+DVkKhZcNXpZXA@mail.gmail.com>
Subject: Re: [PATCH] virtio-console: skip NUL terminator in port name
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Cc: Tommaso Califano <tcalifano@redhat.com>, qemu-devel@nongnu.org,
 qemu-stable@nongnu.org, 
 Laurent Vivier <lvivier@redhat.com>, Amit Shah <amit@kernel.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>,
 qemu-devel-bounces+tcalifano=redhat.com@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1133;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1133.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 at 13:41, Manos Pitsidianakis
<manos.pitsidianakis@linaro.org> wrote:
>
> On Mon, Nov 30, 2026 at 3:31=E2=80=AFPM Tommaso Califano <tcalifano@redha=
t.com> wrote:

> > > VIRTIO spec says:
> > >
> > >    VIRTIO_CONSOLE_PORT_NAME (7)
> > >
> > >       Sent by the device to give a tag to the port. This control comm=
and is immediately followed by the UTF-8 name of the port for identificatio=
n within the guest (without a NUL terminator).
> >
> > Please wrap the paragraph, lines should not be longer than 76
> > characters.
>
> checkpatch did not complain, so I see no reason to send a v2 just for
> this. Thanks though!

Checkpatch doesn't complain about lots of things that are standard
QEMU style requirements. Commit messages definitely should be wrapped
(except for special cases like "this is a URL" or "this is verbatim
output" where wrapping would mangle things).

It's the kind of thing that can be fixed up by the applier, of course.

thanks
-- PMM

