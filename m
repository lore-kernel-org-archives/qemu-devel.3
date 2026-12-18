Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D176606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NqN5218h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeXyH-00047G-95; Fri, 18 Dec 2026 08:26:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeXyG-00046y-76
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:26:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeXyD-0001ER-53
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:26:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797600359;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:in-reply-to:in-reply-to:  references:references;
 bh=S4GuZOi/UiPjXMNrNrVmrMZc5oOmtiOWfeDNDNEjWY4=;
 b=NqN5218hUYVrHNvS9+G2wqFewkd3NIq6t1JTlK3Kozrn+YP+KUqnk/OV+tcIObNeNIcoC7
 gvgGbz2aACywA2Hb7WkoxzVF4noCLT21On/vXtpiQEgX6/cl100Iu1q1BEAzz5sXysztre
 lIuzb4faGGJsDCC8JAI8Emk6orWCD60=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-576-H7JqgHOLOeCXBPzCXjR2Jw-1; Fri,
 18 Dec 2026 13:25:55 +0000
X-MC-Unique: H7JqgHOLOeCXBPzCXjR2Jw-1
X-Mimecast-MFC-AGG-ID: H7JqgHOLOeCXBPzCXjR2Jw_1797600354
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3E54F180035E; Fri, 18 Dec 2026 13:25:54 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 325A31956088; Fri, 18 Dec 2026 13:25:52 +0000 (UTC)
Date: Fri, 18 Dec 2026 13:25:49 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Anatol Belski <anbelski@linux.microsoft.com>
Cc: qemu-devel@nongnu.org, th.huth+qemu@posteo.eu, mvaralar@redhat.com,
 philmd@oss.qualcomm.com, pbonzini@redhat.com, zhao1.liu@intel.com
Subject: Re: [PATCH v3] tests: Add virtio-villain fault injection suite
Message-ID: <ayU0XdQ_D-THciQX@redhat.com>
References: <20261025234922.1766842-1-anbelski@linux.microsoft.com>
 <20261101193218.3612868-1-anbelski@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261101193218.3612868-1-anbelski@linux.microsoft.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 01, 2026 at 08:28:29PM +0100, Anatol Belski wrote:
> Add a test suite that drives the virtio-villain harness against QEMU.
> virtio-villain is a guest side fault injection tool that boots a
> separate guest for each case. Each case supplies invalid virtio driver
> input to test how the device model handles it.
> 
> The harness is added as a git submodule under tests/virtio-villain.
> Case IDs are discovered from source filenames during configuration
> and each case is registered as a Meson test. Meson controls parallel
> execution and timeouts, with one case per runner invocation.
> 
> The suite builds the static guest initramfs and fetches kernels on
> demand for native Linux x86_64 and aarch64 hosts. Generated artifacts
> stay in the build directory and kernel downloads use the QEMU asset
> cache. The build uses the C compiler configured by Meson. KVM is the
> default, while QEMU_TEST_VIRTIO_VILLAIN_ACCEL=tcg selects TCG.
> 
> The check-virtio-villain make target builds and runs the suite without
> adding it to the default check target. Each case retains readable logs
> and JSON reports, with skipped cases reported separately from
> successful tests. Embedded helper tests and documentation are
> included. GitLab CI configuration is added for a Fedora job with TCG.
> 
> Signed-off-by: Anatol Belski <anbelski@linux.microsoft.com>
> ---
> Thanks for the review. I've adapted virtio-villain and subsequently
> the current patch to fulfill the review points. TCG is now supported
> along with KVM, as the latter can be useful for local runs.
> 
> I run the tests regularly, especially when developing new cases, and
> compare the results across all supported VMMs. The failures
> mentioned in the review are not unexpected.
> 
> I submitted a patch for some of the SND issues some time ago:
> https://lore.kernel.org/qemu-devel/20261001224501.1952113-1-anbelski@linux.microsoft.com/T/#u
> 
> I also filed GitLab work item #4117 based on the findings from T0063
> a couple of months ago. Those issues need follow up separately from
> this integration patch.
> 
> 
>  .gitlab-ci.d/buildtest.yml            |  13 +
>  .gitmodules                           |   3 +
>  MAINTAINERS                           |   7 +
>  docs/devel/testing/index.rst          |   1 +
>  docs/devel/testing/virtio-villain.rst |  98 ++++++++
>  scripts/mtest2make.py                 |   3 +-
>  tests/Makefile.include                |   3 +
>  tests/meson.build                     |  54 ++++
>  tests/virtio-villain                  |   1 +
>  tests/virtio-villain-build.py         |  64 +++++
>  tests/virtio-villain-list.py          |  53 ++++
>  tests/virtio-villain-test.py          | 348 ++++++++++++++++++++++++++
>  12 files changed, 647 insertions(+), 1 deletion(-)
>  create mode 100644 docs/devel/testing/virtio-villain.rst
>  create mode 160000 tests/virtio-villain
>  create mode 100644 tests/virtio-villain-build.py
>  create mode 100644 tests/virtio-villain-list.py
>  create mode 100644 tests/virtio-villain-test.py
> 
> diff --git a/.gitlab-ci.d/buildtest.yml b/.gitlab-ci.d/buildtest.yml
> index b1e95395d0..19d6d4c363 100644
> --- a/.gitlab-ci.d/buildtest.yml
> +++ b/.gitlab-ci.d/buildtest.yml
> @@ -148,6 +148,19 @@ functional-system-fedora:
>      IMAGE: fedora
>      MAKE_CHECK_ARGS: check-functional
>  
> +virtio-villain:
> +  extends: .native_test_job_template
> +  needs:
> +    - job: build-system-fedora
> +      artifacts: true
> +  variables:
> +    IMAGE: fedora
> +    QEMU_TEST_VIRTIO_VILLAIN_ACCEL: tcg
> +  script:
> +    - cd build
> +    - make -j"$JOBS" check-virtio-villain
> +  allow_failure: true

The job is failing with 'check-virtio-villain' make target
not found.

The first reason for that is it is tagged to the 'fedora'
job, and that job does not build either x86_64 or aarch64
system emulators, which villain requires.

You can change to the opensuse job as a parent to get
the x86_64 emulator, but then we hit a missing 'cpio'
package.

For that we'll need to refrsh the docker files. See the
'Adding new build pre-requisites' heading in
docs/devel/testing/main.rst for instructions on how
to do that.

To get you started, I added the cpio package mapping
here:

  https://gitlab.com/libvirt/libvirt-ci/-/merge_requests/593

you'll need to update the libvirt-ci submodule in QEMU
add cpio as a dep to qemu.yml and then run
make lcitool-refresh

> +
>  crash-test-fedora:
>    extends: .native_test_job_template
>    needs:
> diff --git a/.gitmodules b/.gitmodules
> index c307216d17..fd3083ca4b 100644
> --- a/.gitmodules
> +++ b/.gitmodules
> @@ -45,3 +45,6 @@
>  [submodule "tests/lcitool/libvirt-ci"]
>  	path = tests/lcitool/libvirt-ci
>  	url = https://gitlab.com/libvirt/libvirt-ci.git
> +[submodule "tests/virtio-villain"]
> +	path = tests/virtio-villain
> +	url = https://github.com/weltling/virtio-villain.git
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 70e9fed776..fa5efa27e0 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -4698,6 +4698,13 @@ F: tests/functional/generic/test_linters.py
>  F: tests/functional/pylintrc
>  F: tests/functional/qemu_test/
>  
> +virtio-villain fault injection test
> +M: Anatol Belski <anbelski@linux.microsoft.com>
> +S: Maintained
> +F: tests/virtio-villain
> +F: tests/virtio-villain-*.py
> +F: docs/devel/testing/virtio-villain.rst
> +
>  Windows Hosted Continuous Integration
>  M: Yonggang Luo <luoyonggang@gmail.com>
>  S: Maintained
> diff --git a/docs/devel/testing/index.rst b/docs/devel/testing/index.rst
> index ccc2fc6cbc..875ef92128 100644
> --- a/docs/devel/testing/index.rst
> +++ b/docs/devel/testing/index.rst
> @@ -10,6 +10,7 @@ testing infrastructure.
>     main
>     qtest
>     functional
> +   virtio-villain
>     acpi-bits
>     ci
>     fuzzing
> diff --git a/docs/devel/testing/virtio-villain.rst b/docs/devel/testing/virtio-villain.rst
> new file mode 100644
> index 0000000000..45f43036e7
> --- /dev/null
> +++ b/docs/devel/testing/virtio-villain.rst
> @@ -0,0 +1,98 @@
> +.. SPDX-License-Identifier: GPL-2.0-or-later
> +
> +virtio-villain
> +==============
> +
> +The virtio-villain suite tests how QEMU handles invalid virtio driver
> +input. The harness boots a separate guest for each case to isolate
> +crashes. Meson registers each case individually and controls parallel
> +execution, timeouts and results.
> +
> +Requirements
> +------------
> +
> +The suite supports native Linux x86_64 and aarch64 builds with the
> +matching system emulator enabled. It uses KVM by default. Set
> +``QEMU_TEST_VIRTIO_VILLAIN_ACCEL=tcg`` to run with TCG. Cross builds are
> +not supported.
> +Building the static guest init requires make, strip, cpio, gzip and
> +static C library support in the C compiler configured by Meson.
> +
> +Meson initializes the submodule at ``tests/virtio-villain`` during
> +configuration.
> +With automatic downloads disabled, initialize the submodule manually
> +before configuring QEMU::
> +
> +  git submodule update --init tests/virtio-villain
> +
> +Running the suite
> +-----------------
> +
> +From the QEMU checkout, run::
> +
> +  make check-virtio-villain
> +
> +Set the accelerator explicitly when running without KVM::
> +
> +  QEMU_TEST_VIRTIO_VILLAIN_ACCEL=tcg make check-virtio-villain
> +
> +The target builds the guest initramfs and fetches kernels on demand.
> +Neither operation runs during a normal QEMU build. Generated files
> +stay under the build directory. Kernel downloads
> +reuse the QEMU asset cache and verify the SHA256 checksum. Set
> +``QEMU_TEST_CACHE_DIR`` to override the cache location or
> +``QEMU_TEST_NO_DOWNLOAD=1`` to require cached kernels.
> +
> +This standalone suite is not part of the functional tests or the
> +default ``make check`` selection. Its Meson suite name is
> +``virtio-villain-optional``, following the QEMU optional suite convention.
> +To run one case directly through Meson::
> +
> +  $BUILD-DIR/run meson test RNG0001-basic
> +
> +Filtering cases
> +---------------
> +
> +Meson test names combine the case ID with a description from the source
> +filename, for example ``RNG0001-basic``. The suite identifies them as
> +virtio-villain tests without repeating that prefix in every name.
> +
> +Pass Meson name filters through ``MTESTARGS`` to run one case by ID::
> +
> +  make check-virtio-villain MTESTARGS='RNG0001-*'
> +
> +Use a wildcard to run a group of cases::
> +
> +  make check-virtio-villain MTESTARGS='RNG*'
> +
> +Multiple filters select the union of their matches::
> +
> +  make check-virtio-villain \
> +    MTESTARGS='RNG* B0196-*'
> +
> +List matching cases without running them::
> +
> +  $BUILD-DIR/run meson test --suite virtio-villain-optional --list 'RNG*'
> +
> +Quote wildcard filters to prevent shell expansion. These are Meson
> +test name filters, not the directory filters of the villain runner.
> +
> +Results and logs
> +----------------
> +
> +Each invocation runs one case with the QEMU binary from the build.
> +
> +PASS and REJECT pass. SKIP and XFAIL are reported as skipped.
> +FAIL, WEDGED and XPASS fail. Runner errors and missing reports fail
> +rather than appearing as successful tests. Unsupported devices and
> +unavailable host services are skipped by the harness.
> +
> +Meson reports each case separately and writes its standard text and
> +JUnit reports under ``<build>/meson-logs/``. Full readable case logs
> +and JSON reports are retained under
> +``<build>/tests/virtio-villain-build/logs/<case>.log`` and ``<case>.json``.
> +The test output always points to its case log.
> +
> +The reporting helper has embedded unit tests that run without a VM::
> +
> +  python3 tests/virtio-villain-test.py --self-test
> diff --git a/scripts/mtest2make.py b/scripts/mtest2make.py
> index 383ea68b16..696c41e9f4 100644
> --- a/scripts/mtest2make.py
> +++ b/scripts/mtest2make.py
> @@ -80,7 +80,8 @@ def emit_prolog(suites, prefix):
>      print(f'all-{prefix}-targets = {all_targets}')
>      print(f'all-{prefix}-xml = {all_xml}')
>      print(f'.PHONY: {prefix} do-meson-{prefix} {prefix}-report.junit.xml $(all-{prefix}-targets) $(all-{prefix}-xml)')
> -    print(f'ninja-cmd-goals += $(foreach s, $(.{prefix}.mtest-suites), $(.{prefix}-$s.deps))')
> +    print(f'ninja-cmd-goals += $(foreach s, $(.{prefix}.mtest-suites), '
> +          f'$(.{prefix}-$(patsubst %-optional,%,$s).deps))')
>      print(f'{prefix}-build: run-ninja')
>      print(f'{prefix} $(all-{prefix}-targets): do-meson-{prefix}')
>      print(f'do-meson-{prefix}: run-ninja; $(if $(MAKE.n),,+)$(MESON) test $(.{prefix}.mtestargs)')
> diff --git a/tests/Makefile.include b/tests/Makefile.include
> index 9f82552ab5..7d13a97f69 100644
> --- a/tests/Makefile.include
> +++ b/tests/Makefile.include
> @@ -16,6 +16,7 @@ check-help:
>  	@echo " $(MAKE) check-tracetool               Run tracetool generator tests"
>  	@echo " $(MAKE) check-block                   Run block tests (all formats/protocols)"
>  	@echo " $(MAKE) check-block-DRIVER            Run block tests (only for format/protocol 'DRIVER')"
> +	@echo " $(MAKE) check-virtio-villain          Run the standalone virtio fault injection suite"
>  ifneq ($(filter $(all-check-targets), check-softfloat),)
>  	@echo " $(MAKE) check-softfloat               Run FPU emulation tests"
>  	@echo " $(MAKE) check-tcg                     Run TCG tests"
> @@ -64,6 +65,8 @@ check-build: run-ninja
>  
>  check-clean:
>  	rm -rf $(BUILD_DIR)/tests/functional
> +	rm -rf $(BUILD_DIR)/tests/virtio-villain-build
> +	rm -f $(BUILD_DIR)/tests/virtio-villain-initramfs.stamp
>  
>  clean: check-clean
>  
> diff --git a/tests/meson.build b/tests/meson.build
> index 5877d2f60b..369b73e29d 100644
> --- a/tests/meson.build
> +++ b/tests/meson.build
> @@ -1,6 +1,60 @@
>  subdir('bench')
>  subdir('qemu-iotests')
>  
> +if host_os == 'linux' and not meson.is_cross_build() and \
> +   cpu in ['x86_64', 'aarch64'] and \
> +   emulators.has_key('qemu-system-' + cpu)
> +
> +  villain_make = find_program('make', required: false)
> +  villain_strip = find_program('strip', required: false)
> +  villain_cpio = find_program('cpio', required: false)
> +  villain_gzip = find_program('gzip', required: false)
> +
> +  if villain_make.found() and villain_strip.found() and \
> +     villain_cpio.found() and villain_gzip.found()
> +    villain_list = files('virtio-villain-list.py')
> +    villain_list_args = get_option('wrap_mode') == 'nodownload' ? \
> +                        ['--no-download'] : []
> +
> +    villain_names = run_command(
> +      python, villain_list, villain_list_args, check: true
> +    ).stdout().strip().split()
> +    villain_sources = run_command(
> +      python, villain_list, villain_list_args, '--sources', check: true
> +    ).stdout().strip().split('\n')
> +
> +    villain_cc = meson.get_compiler('c', native: true).cmd_array()
> +    villain_build_dir = meson.current_build_dir() / 'virtio-villain-build'
> +
> +    villain_initramfs = custom_target(
> +      'virtio-villain-initramfs',
> +      output: 'virtio-villain-initramfs.stamp',
> +      command: [python, files('virtio-villain-build.py'),
> +                '--source', meson.current_source_dir() / 'virtio-villain',
> +                '--build', villain_build_dir, '--arch', cpu,
> +                '--stamp', '@OUTPUT@', '--make', villain_make.full_path(),
> +                '--'] + villain_cc,
> +      depend_files: files(villain_sources
> +                          + ['functional/qemu_test/asset.py']),
> +      build_by_default: false)
> +
> +    foreach name : villain_names
> +      test(name, python,
> +           args: [files('virtio-villain-test.py'),
> +                  '--build', villain_build_dir,
> +                  '--source', meson.current_source_dir() / 'virtio-villain',
> +                  '--qemu', emulators['qemu-system-' + cpu].full_path(),
> +                  name.split('-')[0]],
> +           depends: [villain_initramfs, emulators['qemu-system-' + cpu]],
> +           suite: ['virtio-villain-optional'], timeout: 90)
> +    endforeach
> +
> +  else
> +    message('virtio-villain requires make, strip, cpio and gzip')
> +  endif
> +endif

Worth an extra message

  else
     message('virtio-villain requires native linux build '
             'on x86_64 or aarch64 with the native system '
	     'emulator enabled')



With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


