Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46C4606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jyp+lv+P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdm2y-0008PO-K8; Wed, 16 Dec 2026 05:15:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xdm2r-0008Os-P2
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:15:38 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xdm2p-0001DO-Ss
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:15:37 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso1126885f8f.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 02:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797416133; x=1798020933; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4Wg7fY4T1BpayuqZXXJRtheHTQ0xKpP2S2GCt0mBaQE=;
 b=jyp+lv+Pwi8bVs2Owp5a6rsf9jFPu3UntsUxPz9Jlh2hxpL3pFlQ4ooi1FXYe+UUAc
 5HXn3t9j8xWw4D3qHuuxaz9/hMINbG+UwoAwJFf7YfsuJs8mqCTHwYFbUgiZOmhGuC4O
 L848Ec7se5u+wPM1fj+fvkuMtZdvorKwbN7iWmJFb94QOxXPtQgNLr7sejh0+z7O8fMG
 oYwe6DW3ShaHVlJ5uC7Jjk006kmnbPNyAJ4uqADbHll1U9RhGSuSD7UGyhrHWJBcuvd5
 GqYwVR1vufeSxNkfAvcLV6dGNI/rdTLX7loGX52EZV586leXVWXz1TNFCyJNI4/yYY1I
 QM7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797416133; x=1798020933;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4Wg7fY4T1BpayuqZXXJRtheHTQ0xKpP2S2GCt0mBaQE=;
 b=t8+rB8Q+0zQaxc8Ne1b1tmPPeF/ZnDgvbtuKKj+SiQp5R6XYIX0rdhXqlqGbIswxyJ
 tK3UgBc0T4Vigc0maN+Xe47caxWYlkTUVxeDBPEqORondq1IS++PpCr9+fK+e25U6woE
 WdogaWQtcSThKkkfm8hEZsGKsRiLlakcn7mhHO+8iS1T87wiuFuwk9NzqNHyDYqL4VLy
 B7ouG06U/x3h/0sJ5mqswFeQpU4RsoGy/BADeMX3wqMxf3mVJMRW1sRgtrDQiXTQGn38
 3sYSYVWpGjFey8m3Tqx8JrASP9+sj69lsQ0DWR1zpdlv/E3ta3U4RHTDT/y7VHYO8PwD
 6gUg==
X-Gm-Message-State: AB4q+uG/pakqqHMbl22u1ulsmSCgKIul/JzmvITEcje8gqXxKyO0EACL
 JyXYJCEAo6/wGePo/RLQpvziLFgIW6pQ1xH3N3lTeZz64kgSqZRtDw8UDfgp0vBwbRLbQWxb97f
 trgtg
X-Gm-Gg: AZFdTZeDXMNTt4I//RLjeLsLnuNoz0fbQd+7e+cMABgEztPpTmv92UfXQT/BVw1sCKx
 /yHGV8z/Cf6N6/+RQAbLoBdKFVctP5iqbpnT7ZwF39n6VOFDwV7hxdH1UQUx5NYBgUk8mN/fpPq
 8RT4ra2bN/GBbUdjLGHbu6280scY8aA+icnKLUCCBJQKbl3SUqHnRE8gEPtAFZ9x9z/FvTZ9uX+
 uqGmT+N/ZAb1Zyvx84PmwSgbI4tkM5ZtI/y7+p8vzJ13iEVxmkQO1kW7LoYxV7KigUPPmvA1I9b
 wCA7+L/0FIrUZCq5VSHlR5pYAKWTDpL68H8w7fe81KdVaex576gPWu4LkNLnltR7TElpbJTg0GY
 UtmrPFqQTZWI21bsu0VHQPY7Dxph6b2hLzCtF5n3amImcBy8M2Pe3PZDmQM/bffJ0Jn2Or3lpq2
 haVjlgrUPkc3ysdyHIXOUQX3W5ciF6m8vWug1k6lZPYfZkph5P4SPgZEvwlpFeClFkRzpt5rdjc
 TCNnXT/WsqTobxCLbbnsKeKf4t/pr7ekXtVomPne29ZvHqqIavW+N/P246PQ35ZxTVKQmzENQ3F
 2eQbxxxSJXhxtWTzqY+iBxYYbmRHLyaKkhOKYbrBULKSw9jiltCaSafxA0JJaKatdYhGb78=
X-Received: by 2002:a05:6000:29d7:b0:491:cd7:e96b with SMTP id
 ffacd0b85a97d-4ea7cffb12amr2396019f8f.15.1797416133466; 
 Wed, 16 Dec 2026 02:15:33 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327ac1sm4853642f8f.36.2026.12.16.02.15.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:15:32 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 6F6385F7D9;
 Wed, 16 Dec 2026 10:15:30 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Liviu Ionescu <ilg@livius.net>
Cc: QEMU Developers <qemu-devel@nongnu.org>, Peter Maydell
 <peter.maydell@linaro.org>, Gilles Grimaud <gilles.grimaud@univ-lille.fr>
Subject: Re: Cortex-M0+ and mps2-an383 emulation?
In-Reply-To: <6ADC699F-B045-47B8-993B-2A8D24CC5C88@livius.net> (Liviu
 Ionescu's message of "Tue, 15 Dec 2026 23:07:18 +0200")
References: <6ADC699F-B045-47B8-993B-2A8D24CC5C88@livius.net>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Wed, 16 Dec 2026 10:15:30 +0000
Message-ID: <87ld5ph6pp.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x433.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Liviu Ionescu <ilg@livius.net> writes:

(expand the CC)

> Hi,
>
> For my very extensive tests, I successfully use
> mps2-an385/an386/an500/an505, but I would also need a Cortex-M0+
> board, like mps2-an383.

If you are specifically interested in the Cortex-M0+ you might want to
look at Gilles' series to upstream support for the Pi Pico which also
has a Cortex M0+. We do however model a whole bunch of the MPS boards
because they are fairly well documented reference designs for various
chips.

> I did a quick preliminary study and apparently the effort to do this
> is reasonable.

I would hope so - there is quite a lot of commonality to the design
notes as evidenced in the current breadth of mps2 based boards we
currently support.=20

> If I manage to make it functional in my qemu fork, would you accept it
> upstream?

This is an interesting question given we are now in an age where writing
code is no longer a bottleneck but it still takes time to review code.
We also have to be mindful of how all code entering the code base adds
to the maintenance burden of the project.

If the code comes with a commitment to be involved with reviewing
follow-up patches and addressing bug reports then that can help with the
decision to merge. It is also important to ask if the board proposed is
a useful board to model for the wider community. We already support
quite a zoo of boards in QEMU although we have made efforts to retire
some of the more esoteric models of things that no one seems to be
using.

That said some general guidance for up-streaming:

  - We don't accept PR's, instead we expect a well formed series of
    patches on the mailing list. Well formed means they are broken up
    into easily reviewable chunks that introduce one component and/or
    concept at a time.
=20=20=20=20
  - Good documentation helps. At a minimum there should be page added
    under docs/system/arm that explains what the board models and what
    might be missing from it. Bonus points for good example command
    lines and hints towards software configurations.

  - We should have at least one functional smoke test that boots quickly
    and gives reasonable confidence the modelled devices haven't been
    broken in CI.

  - It is also useful to have a functional test that uses a real-life
    image that someone is shipping rather than some hand crafted binary
    blob that no one knows how to re-create.

Hope that helps,

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

