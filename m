Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84016606A686
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ay1tFTbL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DmZivErd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lAHfftwY;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PUhDzfNo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3TLmrjUw0ZskX4PitwjNO7vOe1rySARwcQolLSuTTtM=; b=Ay1tFTbLYjanB16E8gAwBUCRXv
	F/09ieff8hGhX4ZLEaRyz/s2UJN3u74IYxI+vFJ2F2fy0E3zW5/q5gJb8pH4AFhmHkTKInvpLMkhm
	gtrSZN3TbAoQbDEQgz4a+dwp8YT4s+bwzsrYdt7TdSaW62fT1I95cPoCASW0mWhXh5uA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd902-000000004oO-39eF;
	Mon, 14 Dec 2026 16:34:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd901-000000004oC-2ART
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:34:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PBCFqsd3G7byXjauzOQCheJMmclQ5WAuHdoqGTJswtM=; b=DmZivErd35TRsadHChXsgMwwYg
 j79hKctHbottRTtaCAdNXbqVmFfbkYDqvl+NMdpHuXLwRLS4S4FFjwvk9nj9NvY5sWY7Db6SIPu28
 YWgfCJlbcpdy9SMbN17Kcs9gJfLyQDl9D1t0IWJcxBuy7eD+YMT6pxuduP3oevExBMow=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PBCFqsd3G7byXjauzOQCheJMmclQ5WAuHdoqGTJswtM=; b=lAHfftwYoQeW11P8UeYmKNBHH+
 7P5jdTpSWlQBMCUXdmGsy6V0SuLDUnNdtcaQtiKNqV/QTI6OrJDPZYJO3Cb26CMcBish5kESSRsU4
 miIWtFKAYxaUz9a5YHGJXwnxwkbolY31S0Px6vSjqfL7oLasUQUBBS13mfgNhbm78RI4=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd8zz-000000003jp-3DPk for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:34:05 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso2137445e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 08:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797266037; x=1797870837; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PBCFqsd3G7byXjauzOQCheJMmclQ5WAuHdoqGTJswtM=;
 b=PUhDzfNoei7l0q7pnouBbST7YFVWiVWLCr3XRSS0KeL2/IrVUAtHqSqWY5QtYl+HI1
 sPkt6CRkpktMqFBaeTs8RFXDkPuYiJ+FCL59+2hgjELFUDB9o+gObGigyXIto2Pgkt95
 7t3PkyWoUkFNka4wkG6gaFtx3m0Kcli2hpyuGWQGV4wX6xhmKjly2IfFH3rrflcotovY
 tK13qeUwPdTQAI5cebf7CthsMvAA+p8iE95Ed2ZyvOkTtzLwJ8keXpdrLs++8qeLO8mK
 TwGw+uCWGuR91CH4Mfpm1DongkTbCBJc6FP9DS9naHPSBsiF+FQVRajo6L1WnT14HsxW
 fL/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797266037; x=1797870837;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=PBCFqsd3G7byXjauzOQCheJMmclQ5WAuHdoqGTJswtM=;
 b=0WTwdKLQaBiXhS01f27pravWlxXpBcgLTmKnuPA69f5paTA6YorHjk4fgHwtAAh82Z
 hjtkpb8hzWCCAEyx3gCcR21Ehs3G5Ztu4YbaQBC5klBYUbgAG4kxjQC3Ef672BLy4TLU
 ixLNOVqy8PeXlNTPbyXmkSVK1FnNpwOzaLszRBEMhuUlEuGmDp0xU9fYkuF9kOSt90+X
 2dx1N82c1ZVvIrtyrkTZ+TZjopErOGEltIVp2ifrQBqamtklswwe6ErKYAfiaD1yKFvl
 yR2LK3K2KrITLb3ExfMsk/Y3kj3xTSNn/gjmQrkI/UBUr4XQHKBNcRc3OFdNj0p8TJSN
 3uzQ==
X-Gm-Message-State: APuU4Z9Uk1HJ3chtMObrc6gpx+icKtcXxv3+MbCaQSKHIEJUps/B43Nh
 H49bosG/et+IAI4A4fVMncWaMHyG7M4NZsD3x4vF+kgZ5FivXAC4Qpgm02uV0jUP444nXiGqsoG
 xob9AnyA8FkLu9lCjJxOdlHl6nZ/76iyZ0mkgRehbSn40YmGNF46xbBwTJ2tqDZGW4lNwSHOGOj
 Ux1birmQ==
X-Gm-Gg: AZFdTZd3mH2Wh+LxeoMftgLIj7lVTugmR03eMxSooYZFdVe2mvXzAURyjs4IoFa5v8P
 4TR4ismZWXF+pTXrE5TUrqvE1KXc0snUa3ZnIdZamZSt1qwmg6wmQMSGVHjRtJjCoxZ0MbcB9S3
 /WG7l47HfxNWO22fwPSTi7r8CxubPyT33X5UH4yQSuvLhuGFAyZrnf0sXmYEzt6mqz8fOKTuPUU
 s6TAoQt5i9zK6vtTzZ7F2S7EL8vXPpJMCqSsuGDDH9HJbbFr3VaUrMJpaU46ky1UV67AzkM71Fg
 Wz0UXL0xhiYNMA+e532oYftyEAmSHwdp0OzY1Af0B0hOsDbPnLgAZvLNOPWRVMyX/Y/HIEl68ox
 yCpl5CTPfIk33cwOKnorspXzDJuvJUkuf+B5IDCywa6LjdZGZh8i8ex5pWSg52ljLagwW3yHLn4
 nH777lA//DrtiLJipdWmsQSV29iRlQOLkOcbKK3m4jVXRbh6YnIE+I25PT/vfG+wA2sTgaH4o4t
 w6d64kME7CgNJPWmVhlYTJB+wTmzYvU9uETxIH55fnkuGU9pth+jzxbOFaTXarW8aDiv+VQ0R1x
 Q42tNPN/7EAsNJTfURUWKzJIWak7oaGxEuVhlutLwLonmPbWW5WEWQULhEBPiraX5FEum6QsVbb
 QAJeKg6TIg+vN7kSZMMkIM0ikSydma9HKv5nek4N+bEWP4c+3FhztHt2vNiu8k2BQLOlDPyWQxm
 L6SQMr26Xv768bmKBnlk4enHTW1E4ABFO934AgNg==
X-Received: by 2002:a05:600c:4504:b0:4bd:87f3:b2c9 with SMTP id
 5b1f17b1804b1-4bd8962344amr11710075e9.3.1797266036936; 
 Mon, 14 Dec 2026 08:33:56 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8977c8d4sm12297285e9.4.2026.12.14.08.33.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:33:56 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 16:33:55 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I59b0fc44e924dd1390bb39cfcce5fa9172165472
X-Gerrit-Change-Number: 2403
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2403?usp=email>
X-Gerrit-Commit: f4d7b93f4addc329b59ea3be0a4b022bfca1d192
In-Reply-To: <gerrit.1796289145000.I59b0fc44e924dd1390bb39cfcce5fa9172165472@gerrit.openvpn.net>
References: <gerrit.1796289145000.I59b0fc44e924dd1390bb39cfcce5fa9172165472@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2Mjg5MTQ1MDAwLkk1OWIwZmM0NGU5MjRkZDEzOTBiYjM5Y2ZjY2U1ZmE5MTcyMTY1NDcyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <97d50ee1dc2c9405bd7c86204370da653281a207-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd8zz-000000003jp-3DPk
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socket: print the
 SOCKS control socket's local address
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0572233680292161423=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0572233680292161423==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6Av6HPs3O48="; charset=UTF-8

--6Av6HPs3O48=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Hello Arne Schwabe, 

I'd like you to reexamine a change=2E Please visit
=

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2403?usp=3Demail

to look a=
t the new patch set (#2)=2E


Change subject: socket: print the SOCKS contr=
ol socket's local address
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

socket: print the SOCKS control socket's local address

With =
UDP over SOCKS, --local binds the control socket to the proxy=2E
linksock_p=
rint_addr() looked for a bind address of the remote's family
instead, so an=
 IPv6 proxy with an IPv4 remote and an IPv6 --local found
none and hit ASSE=
RT(cur)=2E

Use the control socket's family in that case, also for the prot=
ocol
shown in the log line=2E

Change-Id: I59b0fc44e924dd1390bb39cfcce5fa91=
72165472
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
---
M src/o=
penvpn/socket=2Ec
1 file changed, 15 insertions(+), 3 deletions(-)


  git =
pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/03/2403/2

dif=
f --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index d3411d8=2E=
=2Efd7da01 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec=

@@ -1189,7 +1189,7 @@
 
 
 static void
-linksock_print_addr(struct link_so=
cket *sock)
+linksock_print_addr(const struct link_socket *sock)
 {
     st=
ruct gc_arena gc =3D gc_new();
     const msglvl_t msglevel =3D (sock->mode=
 =3D=3D LS_MODE_TCP_ACCEPT_FROM) ? D_INIT_MEDIUM : M_INFO;
@@ -1198,6 +1198=
,18 @@
     if (sock->bind_local)
     {
         sa_family_t ai_family =3D=
 sock->info=2Elsa->actual=2Edest=2Eaddr=2Esa=2Esa_family;
+        sa_famil=
y_t bound_af =3D sock->info=2Eaf;
+        /* With UDP over SOCKS the bound=
 socket is the control socket, which
+         * has the proxy's family, no=
t the remote's */
+        if (sock->socks_proxy && sock->info=2Eproto =3D=
=3D PROTO_UDP)
+        {
+            struct openvpn_sockaddr ctrl;
+     =
       socklen_t len =3D sizeof(ctrl=2Eaddr);
+            if (getsockname(=
sock->ctrl_sd, &ctrl=2Eaddr=2Esa, &len) =3D=3D 0)
+            {
+         =
       ai_family =3D bound_af =3D ctrl=2Eaddr=2Esa=2Esa_family;
+          =
  }
+        }
         /* Socket is always bound on the first matching add=
ress,
          * For bound sockets with no remote addr this is the element=
 of
          * the list */
@@ -1210,8 +1222,8 @@
             }
         }=

         ASSERT(cur);
-        msg(msglevel, "%s link local (bound): %s",
=
-            proto2ascii(sock->info=2Eproto, sock->info=2Eaf, true), print_=
sockaddr(cur->ai_addr, &gc));
+        msg(msglevel, "%s link local (bound)=
: %s", proto2ascii(sock->info=2Eproto, bound_af, true),
+            print_=
sockaddr(cur->ai_addr, &gc));
     }
     else
     {

-- 
To view, visit h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2403?usp=3Demail
To unsubscribe, =
or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
G=
errit-Branch: master
Gerrit-Change-Id: I59b0fc44e924dd1390bb39cfcce5fa91721=
65472
Gerrit-Change-Number: 2403
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zv=
an Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-CC: Frank Lichtenheld <frank@lichtenheld=2Ecom>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-A=
ttention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>

--6Av6HPs3O48=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>R=C4=83=
zvan Cojocaru <strong>uploaded patch set #2</strong> to this change=2E</p><=
p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2403?usp=3Demail">V=
iew Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;">socket: print the SOCKS control socket&#39;=
s local address<br><br>With UDP over SOCKS, --local binds the control socke=
t to the proxy=2E<br>linksock_print_addr() looked for a bind address of the=
 remote&#39;s family<br>instead, so an IPv6 proxy with an IPv4 remote and a=
n IPv6 --local found<br>none and hit ASSERT(cur)=2E<br><br>Use the control =
socket&#39;s family in that case, also for the protocol<br>shown in the log=
 line=2E<br><br>Change-Id: I59b0fc44e924dd1390bb39cfcce5fa9172165472<br>Sig=
ned-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/o=
penvpn/socket=2Ec<br>1 file changed, 15 insertions(+), 3 deletions(-)<br><b=
r></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; wh=
ite-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn r=
efs/changes/03/2403/2</pre><pre style=3D"font-family: monospace,monospace; =
white-space: pre-wrap;"><span>diff --git a/src/openvpn/socket=2Ec b/src/ope=
nvpn/socket=2Ec</span><br><span>index d3411d8=2E=2Efd7da01 100644</span><br=
><span>--- a/src/openvpn/socket=2Ec</span><br><span>+++ b/src/openvpn/socke=
t=2Ec</span><br><span>@@ -1189,7 +1189,7 @@</span><br><span> </span><br><sp=
an> </span><br><span> static void</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-linksock_print_addr(struct link_socket *sock)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+linksock_print_addr(const struct link=
_socket *sock)</span><br><span> {</span><br><span>     struct gc_arena gc =
=3D gc_new();</span><br><span>     const msglvl_t msglevel =3D (sock-&gt;mo=
de =3D=3D LS_MODE_TCP_ACCEPT_FROM) ? D_INIT_MEDIUM : M_INFO;</span><br><spa=
n>@@ -1198,6 +1198,18 @@</span><br><span>     if (sock-&gt;bind_local)</spa=
n><br><span>     {</span><br><span>         sa_family_t ai_family =3D sock-=
&gt;info=2Elsa-&gt;actual=2Edest=2Eaddr=2Esa=2Esa_family;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        sa_family_t bound_af =3D sock=
-&gt;info=2Eaf;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    /* With UDP over SOCKS the bound socket is the control socket, which</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+         * has the pro=
xy&#39;s family, not the remote&#39;s */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        if (sock-&gt;socks_proxy &amp;&amp; sock-&gt;i=
nfo=2Eproto =3D=3D PROTO_UDP)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            struct openvpn_sockaddr ctrl;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            socklen_t len =3D sizeof(ctrl=2Eaddr);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (getsoc=
kname(sock-&gt;ctrl_sd, &amp;ctrl=2Eaddr=2Esa, &amp;len) =3D=3D 0)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                ai_family =3D boun=
d_af =3D ctrl=2Eaddr=2Esa=2Esa_family;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        }</span><br><span>         /* Socket is always bound o=
n the first matching address,</span><br><span>          * For bound sockets=
 with no remote addr this is the element of</span><br><span>          * the=
 list */</span><br><span>@@ -1210,8 +1222,8 @@</span><br><span>            =
 }</span><br><span>         }</span><br><span>         ASSERT(cur);</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(msglevel, &quot;%=
s link local (bound): %s&quot;,</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            proto2ascii(sock-&gt;info=2Eproto, sock-&gt;info=2Eaf=
, true), print_sockaddr(cur-&gt;ai_addr, &amp;gc));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        msg(msglevel, &quot;%s link local=
 (bound): %s&quot;, proto2ascii(sock-&gt;info=2Eproto, bound_af, true),</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            print_socka=
ddr(cur-&gt;ai_addr, &amp;gc));</span><br><span>     }</span><br><span>    =
 else</span><br><span>     {</span><br></pre><p>To view, visit <a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2403?usp=3Demail">change 2403</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2403?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5=
9b0fc44e924dd1390bb39cfcce5fa9172165472 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2403 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojoc=
aru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-CC: Frank Lichtenheld &lt;frank@lichtenheld=2Ec=
om&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;ope=
nvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"=
> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-ope=
nvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--6Av6HPs3O48=--


--===============0572233680292161423==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0572233680292161423==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0572233680292161423==--

